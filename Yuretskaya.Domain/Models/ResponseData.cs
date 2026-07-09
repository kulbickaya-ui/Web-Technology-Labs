namespace Yuretskaya.Domain.Models;

public class ResponseData<T>
{
    public T? Data { get; set; }
    public bool Success { get; set; } = true;
    public string? ErrorMessage { get; set; } = string.Empty;

    public static ResponseData<T> OK(T? data) => new() { Data = data };

    public static ResponseData<T> Error(string message) => new()
    {
        ErrorMessage = message,
        Success = false,
        Data = default
    };
}
