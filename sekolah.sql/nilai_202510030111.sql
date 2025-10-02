INSERT INTO public.nilai (siswa_id,mata_pelajaran,nilai) VALUES
	 (1,'Matematika',85),
	 (1,'Fisika',90),
	 (2,'Bahasa Inggris',90),
	 (2,'Geografi',88),
	 (3,'Biologi',95),
	 (3,'Kimia',89),
	 (4,'Bahasa Inggris',94),
	 (4,'Sastra',85),
	 (5,'Sosiologi',80),
	 (5,'Ekonomi',87);
INSERT INTO public.nilai (siswa_id,mata_pelajaran,nilai) VALUES
	 (1,'Matematika',85),
	 (1,'Fisika',90),
	 (2,'Geografi',88),
	 (3,'Biologi',95),
	 (3,'Kimia',89),
	 (4,'Bahasa Inggris',94),
	 (4,'Sastra',85),
	 (5,'Sosiologi',80),
	 (5,'Ekonomi',87);


CREATE TABLE public.nilai (
	id serial4 NOT NULL,
	siswa_id int4 NULL,
	mata_pelajaran varchar(50) NULL,
	nilai int4 NULL,
	CONSTRAINT nilai_pkey PRIMARY KEY (id)
);

ALTER TABLE public.nilai ADD CONSTRAINT nilai_siswa_id_fkey FOREIGN KEY (siswa_id) REFERENCES public.siswa(id);	

DELETE FROM nilai
WHERE siswa_id = (SELECT id FROM siswa WHERE nama = 'Budi Hartono')
  AND mata_pelajaran = 'Ekonomi';
