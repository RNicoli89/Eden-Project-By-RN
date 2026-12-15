ALTER TABLE public.students
  ADD COLUMN IF NOT EXISTS intake_academic_year_id bigint
  REFERENCES public.academic_years(id) ON DELETE SET NULL;

CREATE INDEX IF NOT EXISTS students_intake_academic_year_id_idx
  ON public.students (intake_academic_year_id);
