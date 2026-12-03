// Жобалау үлгісі: Observer
// Жазылу күйі өзгергенде (жасалды / бас тартылды) барлық тыңдаушыларға хабарланады.
using System.Collections.Generic;

public interface IBookingObserver
{
    void Update(Booking booking, string eventName);
}

public class Booking
{
    private readonly List<IBookingObserver> _observers = new List<IBookingObserver>();

    public int Id { get; set; }
    public int ClientId { get; set; }
    public int SlotId { get; set; }
    public string Status { get; private set; } = "confirmed";

    public void Attach(IBookingObserver observer) => _observers.Add(observer);
    public void Detach(IBookingObserver observer) => _observers.Remove(observer);

    private void Notify(string eventName)
    {
        foreach (var o in _observers) o.Update(this, eventName);
    }

    public void Create()  { Status = "confirmed"; Notify("created"); }
    public void Cancel()  { Status = "cancelled"; Notify("cancelled"); }
}

// Клиентке push-хабарлама жібереді
public class ClientNotifier : IBookingObserver
{
    public void Update(Booking booking, string eventName)
    {
        // TODO: FCM арқылы push жіберу
    }
}

// Компания әкімшісіне хабарлама жібереді
public class AdminNotifier : IBookingObserver
{
    public void Update(Booking booking, string eventName)
    {
        // TODO: әкімшіге хабарлама жіберу
    }
}

// Уақытты (time slot) бос деп белгілейді, бас тартылғанда
public class SlotReleaser : IBookingObserver
{
    public void Update(Booking booking, string eventName)
    {
        if (eventName == "cancelled")
        {
            // TODO: слотты босату
        }
    }
}
