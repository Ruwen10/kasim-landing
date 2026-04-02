
$file = Join-Path $PSScriptRoot 'index.html'
$lines = [System.IO.File]::ReadAllLines($file, [System.Text.Encoding]::UTF8)

# Find start/end of Section 5 (benefits) and Section 6 (guarantee)
$s5Start = -1; $s5End = -1
$s6Start = -1; $s6End = -1

for ($i = 0; $i -lt $lines.Length; $i++) {
    if ($lines[$i] -match '<!--\s*Benefits / Transformation') { $s5Start = $i }
    if ($lines[$i] -match '<!--\s*Guarantees') { $s6Start = $i }
}

# Section 5 ends just before Section 6
for ($i = $s5Start; $i -lt $lines.Length; $i++) {
    if ($i -gt $s5Start -and $lines[$i] -match '<!--\s*Guarantees') { $s5End = $i - 1; break }
}
# Section 6 ends just before the next section comment
for ($i = $s6Start + 1; $i -lt $lines.Length; $i++) {
    if ($lines[$i] -match '<!--\s*Final CTA') { $s6End = $i - 1; break }
}

if ($s5Start -lt 0 -or $s5End -lt 0 -or $s6Start -lt 0 -or $s6End -lt 0) {
    Write-Error "Could not locate section markers. s5:$s5Start-$s5End  s6:$s6Start-$s6End"
    exit 1
}

Write-Host "Section 5: lines $($s5Start+1)-$($s5End+1)   Section 6: lines $($s6Start+1)-$($s6End+1)"

$newSection5 = @'
  <!-- Benefits / Transformation -->
  <section id="benefits" class="py-16 md:py-24 bg-frostedBlue">
    <div class="max-w-6xl mx-auto px-4">

      <!-- Section label -->
      <div class="text-center mb-10">
        <span class="inline-block bg-seaGreen text-white text-xs font-semibold uppercase tracking-widest px-3 py-1 rounded-full">Your New Reality</span>
      </div>

      <!-- Two-column layout -->
      <div class="grid md:grid-cols-2 gap-12 items-center">

        <!-- Left: Text Content -->
        <div class="space-y-7">
          <h2 class="font-title text-3xl md:text-4xl font-bold text-jetBlack leading-tight">
            Freedom to Evolve &mdash;<br />While the Machine Runs the Show
          </h2>

          <p class="font-body text-lg text-jetBlack/80">
            When your systems are built right, you stop being the machine &mdash; and start steering it. That's not a fantasy. That's architecture.
          </p>

          <!-- Mini-Retirements card -->
          <div class="bg-white/70 backdrop-blur-sm border border-mutedTeal/50 rounded-2xl p-6 shadow-sm">
            <div class="flex items-start gap-4">
              <div class="w-12 h-12 flex-shrink-0 rounded-xl bg-deepSky/10 border border-deepSky/30 flex items-center justify-center">
                <svg class="w-6 h-6 text-deepSky" fill="currentColor" viewBox="0 0 24 24">
                  <path d="M17 8C8 10 5.9 16.17 3.82 21.34L5.71 22l1-2.3A4.49 4.49 0 008 20c4 0 4-2 8-2s4 2 8 2l.35-.07-.11-.32C23.55 15.04 23 13 17 8zm-1.66 5.26A9.3 9.3 0 0113 15.05C13 12 12 10 9 9a5.5 5.5 0 004.83 1.5A8.43 8.43 0 0115.34 13.26zM12.5 6.5A3 3 0 0112 3.17 5 5 0 007 8h5a3 3 0 00.5-1.5zm5 0A3 3 0 0117 3.17 5 5 0 0022 8h-5a3 3 0 00-.5-1.5z"/>
                </svg>
              </div>
              <div>
                <h3 class="font-title font-bold text-jetBlack text-xl mb-2">Mini-Retirements</h3>
                <p class="font-body text-jetBlack/70">
                  Imagine stepping away for two weeks &mdash; not a vacation you check your phone through, a real disconnect &mdash; and returning to a business that not only survived, but grew. That's the promise of delegation done right. Kasim calls these <strong class="text-deepSky">Mini-Retirements</strong>: scheduled sabbaticals that become possible only when systems, not people's heroics, hold the operation together.
                </p>
              </div>
            </div>
          </div>

          <!-- Freedom to Evolve card -->
          <div class="bg-white/70 backdrop-blur-sm border border-seaGreen/40 rounded-2xl p-6 shadow-sm">
            <div class="flex items-start gap-4">
              <div class="w-12 h-12 flex-shrink-0 rounded-xl bg-seaGreen/10 border border-seaGreen/30 flex items-center justify-center">
                <svg class="w-6 h-6 text-seaGreen" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M13 10V3L4 14h7v7l9-11h-7z" />
                </svg>
              </div>
              <div>
                <h3 class="font-title font-bold text-jetBlack text-xl mb-2">Freedom to Evolve</h3>
                <p class="font-body text-jetBlack/70">
                  When the day-to-day is off your plate, your mind is free for what only you can do: strategy, vision, and growth. You stop reacting and start architecting the <em>next version</em> of your company while your team executes the current one.
                </p>
              </div>
            </div>
          </div>
        </div>

        <!-- Right: Image -->
        <div class="relative">
          <div class="absolute -inset-2 rounded-3xl bg-gradient-to-br from-deepSky/20 to-seaGreen/20 blur-xl"></div>
          <img
            src="images/KASIM ASLAM CONFERENCE.jpg"
            alt="Kasim Aslam speaking at a conference"
            class="relative w-full h-auto rounded-2xl shadow-2xl object-cover"
          />
          <!-- Floating tag -->
          <div class="absolute -bottom-5 -left-5 bg-jetBlack text-white rounded-xl px-4 py-3 shadow-xl">
            <p class="font-title font-bold text-sm">Systems &gt; Hustle</p>
            <p class="font-body text-xs text-white/60">The 3X Freedom Framework</p>
          </div>
        </div>

      </div><!-- end grid -->
    </div>
  </section>
'@

$newSection6 = @'
  <!-- Guarantees / Radical Transparency -->
  <section id="guarantee" class="py-16 md:py-24 px-4">
    <div class="max-w-4xl mx-auto">

      <!-- Teal-background guarantee block -->
      <div class="rounded-3xl p-10 md:p-14 shadow-xl" style="background-color: #80C2AF;">

        <!-- Label -->
        <div class="flex justify-center mb-6">
          <span class="inline-flex items-center gap-2 bg-jetBlack/10 text-jetBlack text-xs font-semibold uppercase tracking-widest px-4 py-1.5 rounded-full">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
            </svg>
            Radical Transparency
          </span>
        </div>

        <h2 class="font-title text-3xl md:text-4xl font-bold text-jetBlack text-center leading-tight mb-6">
          We Will Tell You the Truth<br class="hidden md:block" /> Before You Waste Our Time.
        </h2>

        <!-- Qualifier statement -->
        <div class="bg-jetBlack/10 border border-jetBlack/20 rounded-2xl p-6 mb-8 text-center">
          <p class="font-title font-bold text-jetBlack text-lg md:text-xl">
            This is <span class="underline decoration-2 decoration-jetBlack/60">NOT</span> for hobbyists.
          </p>
          <p class="font-body text-jetBlack/85 mt-2 text-base md:text-lg">
            We only want founders with <strong>$500k+ ARR</strong> who are tired of being the bottleneck.
          </p>
        </div>

        <!-- Supporting bullets -->
        <div class="grid md:grid-cols-2 gap-4 mb-10">
          <div class="flex items-start gap-3">
            <span class="mt-1 flex-shrink-0 w-5 h-5 rounded-full bg-jetBlack/20 flex items-center justify-center text-jetBlack text-xs font-bold">&#10003;</span>
            <p class="font-body text-jetBlack/80 text-sm">You run a real business generating <strong>$500,000+ per year</strong> and you're still the one putting out fires.</p>
          </div>
          <div class="flex items-start gap-3">
            <span class="mt-1 flex-shrink-0 w-5 h-5 rounded-full bg-jetBlack/20 flex items-center justify-center text-jetBlack text-xs font-bold">&#10003;</span>
            <p class="font-body text-jetBlack/80 text-sm">You've tried hiring, outsourcing, and SOPs &mdash; nothing has made you truly <strong>replaceable in the operation</strong>.</p>
          </div>
          <div class="flex items-start gap-3">
            <span class="mt-1 flex-shrink-0 w-5 h-5 rounded-full bg-jetBlack/20 flex items-center justify-center text-jetBlack text-xs font-bold">&#10003;</span>
            <p class="font-body text-jetBlack/80 text-sm">You're not looking for hacks or shortcuts. You're ready to <strong>architect a real system</strong>.</p>
          </div>
          <div class="flex items-start gap-3">
            <span class="mt-1 flex-shrink-0 w-5 h-5 rounded-full bg-jetBlack/20 flex items-center justify-center text-jetBlack text-xs font-bold">&#10007;</span>
            <p class="font-body text-jetBlack/80 text-sm">If you're pre-revenue, exploring ideas, or just curious &mdash; <strong>this is not for you</strong>. Come back when you've built something worth scaling.</p>
          </div>
        </div>

        <!-- CTA inside block -->
        <div class="text-center">
          <a
            href="https://wa.me/5491171661964"
            target="_blank"
            id="guarantee-cta"
            class="inline-block bg-jetBlack text-white font-body font-medium py-3 px-8 rounded-full shadow-lg hover:bg-jetBlack/80 transition-all duration-200"
          >
            I Qualify &mdash; Reserve My Spot &rarr;
          </a>
          <p class="font-body text-xs text-jetBlack/60 mt-3">Free 2-hour webinar &bull; Limited spots &bull; No pitch, just framework</p>
        </div>

      </div><!-- end teal block -->
    </div>
  </section>

'@

# Build new lines array
$before   = $lines[0..($s5Start - 1)]
$middle   = $lines[($s6Start)..($s6End)]  # will be replaced
$after    = $lines[($s6End + 1)..($lines.Length - 1)]

# Rebuild: before + new s5 + blank + new s6 + after
$s5Lines = $newSection5 -split "`r?`n"
$s6Lines = $newSection6 -split "`r?`n"

$combined = $before + $s5Lines + @('') + $s6Lines + $after

[System.IO.File]::WriteAllLines($file, $combined, [System.Text.Encoding]::UTF8)
Write-Host "SUCCESS: Sections 5 and 6 replaced."
