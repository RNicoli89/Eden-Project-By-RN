-- Give the explicitly authorized director account the same V1 permissions as the owner.
ALTER POLICY staff_all_years ON public.academic_years
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_adjustments ON public.charge_adjustments
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_charges ON public.charges
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_enrollments ON public.enrollments
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_contacts ON public.family_contacts
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_fee_types ON public.fee_types
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_allocations ON public.payment_allocations
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_payments ON public.payments
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_grades ON public.school_grades
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_settings ON public.school_settings
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_student_contacts ON public.student_contacts
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_overrides ON public.student_fee_overrides
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_all_students ON public.students
  USING (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_photo_delete ON storage.objects
  USING (bucket_id = 'student-photos' AND lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_photo_insert ON storage.objects
  WITH CHECK (bucket_id = 'student-photos' AND lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_photo_read ON storage.objects
  USING (bucket_id = 'student-photos' AND lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));

ALTER POLICY staff_photo_update ON storage.objects
  USING (bucket_id = 'student-photos' AND lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'))
  WITH CHECK (bucket_id = 'student-photos' AND lower(coalesce(auth.jwt()->>'email','')) in ('robertonicoli89@gmail.com','marher454@gmail.com'));
