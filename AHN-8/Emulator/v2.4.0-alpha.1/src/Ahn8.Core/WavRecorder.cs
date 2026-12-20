using System.Text;

namespace Ahn8;

// Seekable PCM RIFF stream. Writes exact guest output, never the monitor mix.
public sealed class WavRecorder : IDisposable
{
    private readonly BinaryWriter writer;
    private uint bytes;
    private bool closed;
    public WavRecorder(Stream stream)
    {
        if(!stream.CanSeek||!stream.CanWrite||stream.Position!=0)throw new ArgumentException("WAV requires an empty seekable writable stream.");
        stream.SetLength(0);writer=new BinaryWriter(stream,Encoding.ASCII,false);
        writer.Write("RIFF"u8);writer.Write(0u);writer.Write("WAVEfmt "u8);writer.Write(16u);
        writer.Write((ushort)1);writer.Write((ushort)2);writer.Write(48000u);writer.Write(192000u);
        writer.Write((ushort)4);writer.Write((ushort)16);writer.Write("data"u8);writer.Write(0u);
    }
    public uint Frames=>bytes/4;
    public void Write(StereoSample sample)
    {
        ObjectDisposedException.ThrowIf(closed,this);
        if(bytes>uint.MaxValue-40)throw new InvalidOperationException("RIFF size limit reached.");
        writer.Write(sample.Left);writer.Write(sample.Right);bytes+=4;
    }
    public void Dispose()
    {
        if(closed)return;closed=true;
        try{writer.BaseStream.Position=4;writer.Write(bytes+36);writer.BaseStream.Position=40;writer.Write(bytes);}
        finally{writer.Dispose();}
    }
}
