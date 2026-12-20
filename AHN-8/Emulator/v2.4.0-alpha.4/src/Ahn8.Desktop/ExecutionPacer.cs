namespace Ahn8.Studio;

// Fractional credits preserve sub-instruction time across UI ticks.
// Inputs are elapsed monotonic seconds, so pacing does not depend on frame rate.
public sealed class ExecutionPacer
{
    public static readonly int[] Rates=[1,5,10,25,50,100,250,500,1000,2500,5000,10000,25000,50000,0];
    private double credit;
    public void Reset(bool immediate=false)=>credit=immediate?1:0;
    public int Budget(int rate,double seconds)
    {
        if(rate==0)return 12000;
        credit=Math.Min(credit+Math.Max(0,seconds)*rate,Math.Max(1,rate*0.25));
        int count=Math.Min(12000,(int)credit);
        credit-=count;
        return count;
    }
}
