drop policy if exists "Users can update their moment photos" on storage.objects;
create policy "Users can update their moment photos"
  on storage.objects for update
  to authenticated
  using (
    bucket_id = 'moments'
    and auth.uid()::text = (storage.foldername(name))[1]
  )
  with check (
    bucket_id = 'moments'
    and auth.uid()::text = (storage.foldername(name))[1]
  );
