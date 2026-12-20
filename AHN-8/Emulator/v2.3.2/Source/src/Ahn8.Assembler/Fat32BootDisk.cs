using System.Buffers.Binary;
using System.Text;
namespace Ahn8.Assembly;

// A8B1 occupies sectors 1..57. The first MBR partition starts at LBA64.
// This creates a real FAT32 volume (65536 one-sector clusters).
public static class Fat32BootDisk
{
    public sealed record Entry(string Name,byte[] Bytes);
    public const int PartitionStart=64, Reserved=32, FatSectors=513, DataClusters=65536;
    public const int TotalSectors=Reserved+2*FatSectors+DataClusters;
    public const int FatStart=PartitionStart+Reserved, DataStart=FatStart+2*FatSectors;
    public const int DiskSectors=PartitionStart+TotalSectors;
    private static void W(Span<byte> b,int off,ushort n)=>BinaryPrimitives.WriteUInt16LittleEndian(b[off..],n);
    private static void D(Span<byte> b,int off,uint n)=>BinaryPrimitives.WriteUInt32LittleEndian(b[off..],n);
    public static byte[] ShortName(string name)
    {
        string[] parts=name.ToUpperInvariant().Split('.');
        if(parts.Length!=2||parts[0].Length is <1 or >8||parts[1]!="A8X"||
            parts[0].Any(c=>!char.IsAsciiLetterOrDigit(c)&&c!='_'&&c!='-'))
            throw new LinkError("Application filenames must be ASCII 8.3 with .A8X extension (letters, digits, _ or -).");
        return Encoding.ASCII.GetBytes(parts[0].PadRight(8)+parts[1]);
    }
    public static void InstallFont(Span<byte> image)
    {
        using var font=typeof(Fat32BootDisk).Assembly.GetManifestResourceStream("Ahn8.Font")??throw new LinkError("Missing system font");
        Span<byte> rows=image.Slice(59*512,2048);font.ReadExactly(rows);
        "A8F1"u8.CopyTo(image.Slice(58*512,4));
        int sum=0;foreach(byte b in rows)sum+=b;
        W(image,58*512+4,unchecked((ushort)sum));
    }
    public static byte[] Create(ReadOnlySpan<byte> menu,IEnumerable<Entry> entries)
    {
        Entry[] files=entries.ToArray();
        if(files.Length>128)throw new LinkError("Limit 128 root applications per generated disk.");
        var names=new HashSet<string>(StringComparer.Ordinal);
        foreach(var f in files)
        {
            if(!names.Add(Encoding.ASCII.GetString(ShortName(f.Name))))throw new LinkError("Duplicate short filename: "+f.Name);
            ApplicationImage.Validate(f.Bytes);
        }
        byte[] image=new byte[DiskSectors*512];
        BootDisk.Package(menu).CopyTo(image,0);
        InstallFont(image);
        Span<byte> mbr=image.AsSpan(0,512);
        mbr[446+1]=0xFE;mbr[446+2]=0xFF;mbr[446+3]=0xFF;
        mbr[450]=0x0C;mbr[451]=0xFE;mbr[452]=0xFF;mbr[453]=0xFF;
        D(mbr,454,PartitionStart);D(mbr,458,TotalSectors);W(mbr,510,0xAA55);
        Span<byte> bpb=image.AsSpan(PartitionStart*512,512);
        bpb[0]=0xEB;bpb[1]=0x58;bpb[2]=0x90;"AHN8FAT "u8.CopyTo(bpb[3..]);
        W(bpb,11,512);bpb[13]=1;W(bpb,14,Reserved);bpb[16]=2;bpb[21]=0xF8;
        W(bpb,24,63);W(bpb,26,255);D(bpb,28,PartitionStart);D(bpb,32,TotalSectors);
        D(bpb,36,FatSectors);D(bpb,44,2);W(bpb,48,1);W(bpb,50,6);
        bpb[64]=0x80;bpb[66]=0x29;D(bpb,67,0xA8F32001);
        "AHN8 APPS  "u8.CopyTo(bpb[71..]);"FAT32   "u8.CopyTo(bpb[82..]);W(bpb,510,0xAA55);
        bpb.CopyTo(image.AsSpan((PartitionStart+6)*512,512));
        void SetFat(int cl,uint n)
        {
            D(image.AsSpan(FatStart*512),cl*4,n);
            D(image.AsSpan((FatStart+FatSectors)*512),cl*4,n);
        }
        SetFat(0,0x0FFFFFF8);SetFat(1,0x0FFFFFFF);
        // Include volume label, then short file entries; root chain spans as needed.
        int rootClusters=(files.Length+2+15)/16;
        int next=2+rootClusters;
        for(int i=0;i<rootClusters;i++)SetFat(2+i,i+1<rootClusters?(uint)(3+i):0x0FFFFFFF);
        "AHN8 APPS  "u8.CopyTo(image.AsSpan(DataStart*512,11));image[DataStart*512+11]=8;
        for(int i=0;i<files.Length;i++)
        {
            var f=files[i];int count=(f.Bytes.Length+511)/512,first=next;
            // Deliberately allocate alternating descending links within each extent.
            // A file reader must follow FAT, not assume increasing contiguous LBAs.
            int[] chain=Enumerable.Range(next,count).Reverse().ToArray();next+=count;
            if(next>DataClusters+2)throw new LinkError("FAT32 image full.");
            first=chain[0];
            for(int j=0;j<count;j++)
            {
                SetFat(chain[j],j+1<count?(uint)chain[j+1]:0x0FFFFFFF);
                f.Bytes.AsSpan(j*512,Math.Min(512,f.Bytes.Length-j*512)).CopyTo(image.AsSpan((DataStart+chain[j]-2)*512,512));
            }
            Span<byte> ent=image.AsSpan(DataStart*512+(i+1)*32,32);
            ShortName(f.Name).CopyTo(ent);ent[11]=0x20;
            W(ent,20,(ushort)(first>>16));W(ent,26,(ushort)first);D(ent,28,(uint)f.Bytes.Length);
            W(ent,16,0x5D91);W(ent,18,0x5D91);W(ent,24,0x5D91);
        }
        Span<byte> info=image.AsSpan((PartitionStart+1)*512,512);
        D(info,0,0x41615252);D(info,484,0x61417272);D(info,488,(uint)(DataClusters-(next-2)));
        D(info,492,(uint)next);D(info,508,0xAA550000);
        info.CopyTo(image.AsSpan((PartitionStart+7)*512,512));
        return image;
    }
}
