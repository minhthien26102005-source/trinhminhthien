using System;

namespace Sinhvien
{
	public class Pupil
	{
		public int Code { get; set; }
		public string FullName { get; set; }
		public int YearsOld { get; set; }

		public Pupil() { }

		public Pupil(int code, string fullName, int yearsOld)
		{
			Code = code;
			FullName = fullName;
			YearsOld = yearsOld;
		}

		public void Nhap()
		{
			int t;

			Console.Write("Nhập mã học sinh: ");
			while (!int.TryParse(Console.ReadLine(), out t))
				Console.Write("Sai, hãy nhập mã dạng số: ");
			Code = t;

			Console.Write("Nhập họ tên học sinh: ");
			FullName = Console.ReadLine();

			Console.Write("Nhập tuổi: ");
			while (!int.TryParse(Console.ReadLine(), out t))
				Console.Write("Tuổi phải là số. Nhập lại: ");
			YearsOld = t;
		}

		public void Xuat()
		{
			Console.WriteLine($"Mã: {Code} | Họ tên: {FullName} | Tuổi: {YearsOld}");
		}
	}
}
