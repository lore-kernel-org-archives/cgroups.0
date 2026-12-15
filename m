Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362008;
	b=KKu9cyrTTxt7+pVSrWfXqM3wDUZ4NGIEB8522TQd69k14CpY6GA1fLlrXRBuh8OoCu2X
	 FrQajg6vcMns3HcxlCkc/R4V+b5EJLsQ+NW1LqGhxRJKn7QoJurj5+OKjNhLCgZiS5HcT
	 lO0ORjKUlZKKlPhJZhXEIT61Eo8HdgJgpGKDNJ+iRe5h0oSz+S2f9A0WRSYo8FkbxpbzR
	 SzYuvVly3P3yoDF2ukdsdzaSmgg9o5b9fedi1G4sdqZN/2zxGSgAItC+yqkO54kent54M
	 pVKrEXx9W46NdoV1t3k3ehZc6FZ2a/3gPxLfdZc1UOSH/k3LBROQVhBogrIVRxXj7ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362008;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8NRE/HsRfxbvXDO5rn3UvgarUahNwicaID+ukkox3B8=;
	b=4lZWpw8gOGZIg02cIbr6D1M4yOSz6Qr5ih1H8ztxfLaciPqAMLrNsg5i3CG70v8bzPV2
	 /hdQy/90GEnQVgLajPxhuovNvNHYbKXHnUjAp3q8m9zXLi2laSmy+ZxC20rsf4j32YsUt
	 Qix6UPpFxrZ8J3x8EFr+ygbE07ZwAATmjdEB8CGXaRY7CvNyZV6yhuPHMzBfQF5YBacPE
	 2cth5i7bTWP8/oQJhw+i9Bef0hi2OA0Jvkbih+xW5NnX1Jpryv0izSfoQEhjtnq4ekX2A
	 suCZ4OyumN71zisIEc7eW+JQ+zeEmUxUnO6tD1yOFWdHERNZa9Q5Kf4FsbU4AQpbY5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jpE6PVe7;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B32D606A31D;
	Tue, 15 Dec 2026 19:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B32D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jpE6PVe7
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 2067920B716C; Tue, 15 Dec 2026 11:13:21 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2067920B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797362001;
	bh=8NRE/HsRfxbvXDO5rn3UvgarUahNwicaID+ukkox3B8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jpE6PVe7Uuur6Iqt3vsQeKeBynXd/9L2PnKL87XzC2pxVRvwRicwof1vBcOpXA0HQ
	 yyq5LYPYVduRWwSsmd2yLrFcDKRTDagkd2TiomNGoXh2UUu/94d9KCPEtT0F8EDAkI
	 ZCHMtudWl1mnONuZVD+Oqk5a2NEcf35hWnaNe8Rw=
Date: Tue, 15 Dec 2026 11:13:21 -0800
From: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: kees@kernel.org, rppt@kernel.org, juri.lelli@redhat.com,
	nik.borisov@suse.com, tglx@kernel.org, vschneid@redhat.com,
	kprateek.nayak@amd.com, vincent.guittot@linaro.org, bp@alien8.de,
	jpoimboe@kernel.org, cgroups@vger.kernel.org, tony.luck@intel.com,
	david@kernel.org, mingo@redhat.com, akpm@linux-foundation.org,
	linux-mm@kvack.org, seanjc@google.com, ljs@kernel.org,
	zhangguopeng@kylinos.cn, dietmar.eggemann@arm.com, mhocko@suse.com,
	vinicius.gomes@intel.com, vbabka@kernel.org,
	linux-kernel@vger.kernel.org, peterz@infradead.org,
	surenb@google.com, hpa@zytor.com, x86@kernel.org,
	dmatlack@google.com, tim.c.chen@linux.intel.com,
	kexec@lists.infradead.org, pratyush@kernel.org,
	dave.hansen@linux.intel.com, rostedt@goodmis.org,
	gmonaco@redhat.com, jgross@suse.com, mgorman@suse.de,
	graf@amazon.com, linux-edac@vger.kernel.org, liam@infradead.org,
	ridong.chen@linux.dev, blum@kernel.org, longman@redhat.com,
	bsegall@google.com, srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com
Subject: Re: [PATCH v2 4/8] x86/cacheinfo, mtrr: Skip stop_machine rendezvous
 in cache_ap_online() when MTRRs match
Message-ID: <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261019011446.834487-1-pasha.tatashin@soleen.com>
 <20261019011446.834487-5-pasha.tatashin@soleen.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="s80DGtgJQ10uoz9g"
Content-Disposition: inline
In-Reply-To: <20261019011446.834487-5-pasha.tatashin@soleen.com>


--s80DGtgJQ10uoz9g
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Oct 18, 2026 at 09:14:42PM -0400, Pasha Tatashin wrote:
> During initial boot (cache_aps_init()) and across warm CPU offline/online
> cycles, the AP's hardware MTRR MSRs have already been programmed to match
> the saved mtrr_state. Stopping all online CPUs in stop_machine (and
> flushing caches on the AP) when the AP's MTRRs already match mtrr_state
> is unnecessary.

The same check can help at boot as well. Once all the CPUs are up,
cache_aps_init() stops them all with stop_machine(), and each CPU sets
up its MTRRs and PAT again in cache_cpu_init(). That takes
cache_disable_lock, so the CPUs do it one at a time, and each one may
flush its caches while the others wait. With 640 vCPUs that adds up to
about 50 ms.

Since the MTRRs normally match already, all the CPUs can instead check
them at the same time with mtrr_generic_state_matches() from this patch
and just set up their PAT. The stop_machine() rendezvous is then only
needed if a CPU doesn't match. Something like this on top of your
patch:

--- a/arch/x86/kernel/cpu/cacheinfo.c
+++ b/arch/x86/kernel/cpu/cacheinfo.c
@@ -802,15 +802,41 @@ static int cache_ap_offline(unsigned int cpu)
 	return 0;
 }
=20
+static void cache_check_mtrrs(void *info)
+{
+	atomic_t *mismatch =3D info;
+
+	if ((memory_caching_control & CACHE_MTRR) &&
+	    !mtrr_generic_state_matches()) {
+		atomic_inc(mismatch);
+		return;
+	}
+
+	if (memory_caching_control & CACHE_PAT)
+		pat_cpu_init();
+}
+
 /*
  * Delayed cache initialization for all AP's
  */
 void cache_aps_init(void)
 {
+	atomic_t mismatch =3D ATOMIC_INIT(0);
+
 	if (!memory_caching_control || !get_cache_aps_delayed_init())
 		return;
=20
-	stop_machine(cache_rendezvous_handler, NULL, cpu_online_mask);
+	/*
+	 * The firmware normally sets up the same MTRRs on all CPUs, so they
+	 * already match mtrr_state, which was read from the boot CPU. Check
+	 * all CPUs at the same time, and only stop them all if one of them
+	 * differs: cache_cpu_init() runs on one CPU after the other and
+	 * flushes the caches, which adds up with many CPUs.
+	 */
+	on_each_cpu(cache_check_mtrrs, &mismatch, 1);
+	if (atomic_read(&mismatch))
+		stop_machine(cache_rendezvous_handler, NULL, cpu_online_mask);
+
 	set_cache_aps_delayed_init(false);
 }
=20

On a Hyper-V guest with 640 vCPUs (AMD EPYC 9965), smp_init() goes
=66rom 837 ms to 780 ms with this on top of your patch (mean of 3 boots
each). The boot logs show no new warnings, and after boot the PAT and
the MTRRs read back the same on all 640 CPUs as without the change.
If you think it fits your series, feel free to fold it in. Otherwise I
can post it on top once yours is in.

- Saurabh

--s80DGtgJQ10uoz9g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCayGRTAAKCRBbHLbp+maJ
pnJJAP49ac6nQXs6MAa3/anR7zqn3JY4P18xO3qZLYAFLVy9YQEAtJ1cNOnlMU1s
7OlNeNwj5ZyEYNuWa186PZjC4/KU4gk=
=KdfD
-----END PGP SIGNATURE-----

--s80DGtgJQ10uoz9g--
