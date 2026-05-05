using Microsoft.EntityFrameworkCore;
using VTGym.Models;
using VTGym.Services;
var builder = WebApplication.CreateBuilder(args);

// ================================
// Add services
// ================================

builder.Services.AddControllers();

// Database connection
builder.Services.AddDbContext<VtGymDbContext>(options =>
    options.UseMySql(
        builder.Configuration.GetConnectionString("DefaultConnection"),
        ServerVersion.AutoDetect(builder.Configuration.GetConnectionString("DefaultConnection"))
    ));
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAll",
        policy =>
        {
            policy.AllowAnyOrigin()
                  .AllowAnyMethod()
                  .AllowAnyHeader();
        });
});
// Swagger
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

builder.Services.AddScoped<MemberService>();
builder.Services.AddScoped<FaceCheckinService>();
var app = builder.Build();

// ================================
// Configure middleware
// ================================

if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();
app.UseStaticFiles();
app.UseAuthorization();
app.UseCors("AllowAll");
app.MapControllers();

app.Run();