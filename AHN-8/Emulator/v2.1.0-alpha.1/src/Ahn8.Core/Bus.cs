namespace Ahn8;

// A call is one completed byte transfer. Reads may have side effects.
public interface IBus
{
    byte Read(ushort address);
    void Write(ushort address, byte value);
}

public sealed class FlatRam : IInspectableBus
{
    public const int Size = 65536;
    private readonly byte[] memory = new byte[Size];
    public Span<byte> Bytes => memory;
    public byte Read(ushort address) => memory[address];
    public byte Peek(ushort address) => memory[address];
    public void Write(ushort address, byte value) => memory[address] = value;

    public void Load(ReadOnlySpan<byte> image, ushort origin = 0)
    {
        if (image.Length > Size - origin)
            throw new ArgumentException("Image does not fit at this origin.", nameof(image));
        image.CopyTo(memory.AsSpan(origin));
    }
}

// Device methods receive offsets from the start of their region.
// An unmapped address falls through to the backing bus.
public sealed class MappedBus(IBus backing) : IBus
{
    private readonly List<(ushort First, ushort Last, IBus Device)> regions = [];

    public void Map(ushort first, ushort last, IBus device)
    {
        ArgumentNullException.ThrowIfNull(device);
        if (first > last || regions.Any(r => first <= r.Last && last >= r.First))
            throw new ArgumentException("Reversed or overlapping mapping.");
        regions.Add((first, last, device));
    }

    public byte Read(ushort address)
    {
        foreach (var r in regions)
            if (address >= r.First && address <= r.Last)
                return r.Device.Read((ushort)(address - r.First));
        return backing.Read(address);
    }

    public void Write(ushort address, byte value)
    {
        foreach (var r in regions)
        {
            if (address < r.First || address > r.Last) continue;
            r.Device.Write((ushort)(address - r.First), value);
            return;
        }
        backing.Write(address, value);
    }
}

public enum TransferKind { Fetch, Read, Write }
public readonly record struct Transfer(TransferKind Kind, ushort Address, byte Value)
{
    public override string ToString() => $"{Kind.ToString()[0]}{Address:X4}={Value:X2}";
}
