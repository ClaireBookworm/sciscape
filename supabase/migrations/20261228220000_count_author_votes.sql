-- Count votes from a publication's signing key and author accounts like any other account.
-- Each account still contributes at most one point, so an author can add or remove one point.
create or replace view sciscape_private.eligible_vote_accounts as
select distinct v.publication_id, v.id as vote_id, v.key_x, c.account_type, c.account_id, v.value
  from sciscape_private.visible_votes v
  join sciscape_private.vote_claims vc on vc.vote_id = v.id
  join sciscape_private.account_claims c on c.id = vc.claim_id
 where v.value <> 0 and not v.revoked and c.invalidated_at is null;

select sciscape_private.refresh_vote_counts(null);
