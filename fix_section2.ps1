$path = "c:\Users\Personal\Desktop\LANDING PAGE\index.html"
$content = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

$newSection = @"
  <!-- Problem / Solution -->
  <section id="problem" class="py-16 px-4 md:py-24 max-w-5xl mx-auto">
    <!-- Socratic Hook -->
    <div class="mb-10">
      <span class="inline-block bg-seaGreen text-white text-xs font-semibold uppercase tracking-widest px-3 py-1 rounded-full mb-4">The Founder's Trap</span>
      <h2 class="font-title text-3xl md:text-4xl font-bold text-jetBlack leading-tight mb-6">
        Are you running a company &mdash;<br class="hidden md:block" /> or are you just a very expensive
        <span class="text-deepSky italic">"Digital Handyman?"</span>
      </h2>
      <p class="font-body text-lg text-jetBlack/80 mb-4">
        Be honest with yourself. When you leave for the weekend, does work stop? When a key person quits, does the whole operation wobble? If yes, you don't own a business &mdash; you <em>are</em> the business. That's not a company. That's a high-stress, poorly-paid job you can never escape.
      </p>
      <p class="font-body text-lg text-jetBlack/80 mb-8">
        Real CEOs architect systems. They don't firefight tasks.
      </p>
    </div>

    <!-- Fractal 80/20 Explanation -->
    <div class="grid md:grid-cols-2 gap-8 mb-10">
      <div class="bg-white/70 backdrop-blur-sm border border-mutedTeal/40 rounded-2xl p-6 shadow-sm">
        <div class="flex items-center gap-3 mb-3">
          <div class="w-10 h-10 rounded-full bg-deepSky/10 flex items-center justify-center text-deepSky font-bold text-lg">1%</div>
          <h3 class="font-title font-bold text-jetBlack text-xl">The Fractal 80/20 Principle</h3>
        </div>
        <p class="font-body text-jetBlack/80">
          Inside every team, 20% of the people produce 80% of the results. But inside <em>that</em> 20%, there is another 20% &mdash; the top 1% of your entire org. Kasim calls these people <strong class="text-seaGreen">"Human Miracles."</strong> They do what no system, no SOP, no software can replicate. Your entire job as CEO is to find them, protect them, and build everything else around them.
        </p>
      </div>
      <div class="bg-white/70 backdrop-blur-sm border border-mutedTeal/40 rounded-2xl p-6 shadow-sm">
        <div class="flex items-center gap-3 mb-3">
          <div class="w-10 h-10 rounded-full bg-seaGreen/10 flex items-center justify-center text-seaGreen font-bold text-lg">&rarr;</div>
          <h3 class="font-title font-bold text-jetBlack text-xl">From Handyman to Architect</h3>
        </div>
        <p class="font-body text-jetBlack/80">
          The shift isn't about working harder or hiring more. It's about applying the <strong>3X Freedom Framework</strong> to systematically remove yourself from every function that doesn't require your genius. When the system runs without you, you stop being a bottleneck &mdash; and start being a CEO.
        </p>
      </div>
    </div>

    <div class="text-center">
      <a href="https://wa.me/5491171661964" target="_blank" id="problem-cta" class="inline-block bg-deepSky text-white font-body font-medium py-3 px-8 rounded-full shadow-lg hover:bg-deepSky/80 transition-all duration-200">Reserve My Free Spot &rarr;</a>
    </div>
  </section>
"@

# Use regex to replace the old section
$pattern = '(?s)  <!-- Problem / Solution -->.*?  </section>'
$result = [regex]::Replace($content, $pattern, $newSection.TrimEnd(), [System.Text.RegularExpressions.RegexOptions]::Singleline, [System.TimeSpan]::FromSeconds(5))

if ($result -eq $content) {
    Write-Host "NO CHANGE - pattern not matched"
} else {
    [System.IO.File]::WriteAllText($path, $result, [System.Text.Encoding]::UTF8)
    Write-Host "SUCCESS - Section 2 updated"
}
