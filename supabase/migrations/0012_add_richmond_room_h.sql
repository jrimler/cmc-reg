-- Richmond's Room H is back in ASAP as a teaching room, "(H) Room H -- RDB"
-- (0009 removed it along with G and N when all three were storage).
--
-- Every Richmond view (Room Detail, Room Plan and both its prints, Daily
-- Digest, Room Signs) pins exactly the rooms tagged 'physical', in
-- display_order, so seeding this one row is all it takes. Without it H would
-- only appear once a Master Scheduler upload seeded it as 'needs_review', and
-- then only as an unordered extra column on days it's booked.
--
-- display_order 8 is H's original slot from 0004, still free: F is 6, the
-- Multi-Purpose room (I) is 9.
--
-- Safe to re-run, and safe if an upload already seeded H as 'needs_review':
-- the ON CONFLICT retags that row instead of duplicating it.

insert into rooms (site, raw_facility_label, room_type, display_order)
values ('Richmond Branch', '(H) Room H -- RDB', 'physical', 8)
on conflict (site, raw_facility_label)
do update set room_type = 'physical', display_order = excluded.display_order;
