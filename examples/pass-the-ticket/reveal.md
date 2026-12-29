# The 10 am update never reached the shop

Rolling back a test site would leave the live checkout unchanged. The useful clue came from support. Only delivery asks **rates** for a price.

We ran the same three fictional events through DevWorkroom's ChangeTrace analysis locally. The only input we changed was **Related services**.

- **[First run](first.json) · 0 relevant changes.** We left Related services blank. The tool had no evidence connecting checkout to rates.
- **[Second run](second.json) · 1 relevant change.** We added `rates`. The price rules changed at 09:58, four minutes before the first failure.

The carrier notice still appears in the timeline. We entered it as an observation, so it isn't ranked as a change. It could still matter.

**Next check** · In an authorised test shop, compare a working quote under the previous rules with a failed one under the new rules. Keep the sample basket and postcode the same. Check which rule matched and whether the carrier returned a price. A lead alone cannot tell you what to roll back.

The sample files store times in UTC. The cards show Sydney time on 29 December 2026. You can do this exercise by hand. ChangeTrace relies on the events and service relationships you supply.

If you repeat this handover after releases, a subscription lets you build a timeline and rank relevant changes each time the team adds evidence. [Compare DevWorkroom plans](https://devworkroom.com/?utm_source=github&utm_medium=workshop&utm_campaign=pass_the_ticket#pricing)
