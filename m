Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362275;
	b=IrppS255+ij4OEITSIW+3+l385/FIZKQ+/CP3ACAZbFzh586u6lI35JzfSOMDS8aFdGY
	 b+BRTpKMKAooKPMQ8bWKDGaTkVRZgjlXX7guKgjK0PgJyV2F9RavD8SOmDi7oY2N5U/xg
	 HbWUn2FjOTG3yS33s80Kd7r+m/a4QoUgE5sXG4JTqLKj6X5vyOk07OqqrQC2hIxTDB1Lw
	 Xg5RyN/geT7TVGYFXXgH91XAsnGtYwdGi8IHl4+Fu7ogigO39qSeXolj7hBzq8O0trZir
	 GfqsFO9+i28VwPzh/devhB4cMEhmft7j4b8dnKV1+S/hNv8j3bmlVIRv8YCk03G/G5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362275;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UJ02ZNgxlRZ+p+gh+GUzAmregZVhN/MgVzi99pLOExI=;
	b=wVVoYGitKQ+hpbNmtV0VZRKrMB8Fe7/n0IPc21LSVXE9qipEuhLR12uuhmWucpK2j5+W
	 S2XlW9rlJehEN2TeiqdEH3FYjwo156LYwfj8bOXICoOhJs+jXB28tgbEKKME19KaE+BPC
	 W+CB1rd0wgR30D2ssy+o1E5/yKUjOWEQ+Twc/sVB+oRlz4iYJWtndKoWHozzNXTjUXGxx
	 14HVvB6cRoBCzSQlJ8JXkQ0BhgNnEG2RjwdlE90oUB+AIet1uFPKtgSXgGVH8A48Sr2fc
	 VaO2JULcG39jN/VsWOsYqStBUZnRATRRvOZVLhHmnWfZFzW0k+XhRX6XrDzqPKNmUbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bdERUo5V;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1404F606A31D;
	Tue, 15 Dec 2026 19:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1404F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bdERUo5V
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 17C1320B716D; Tue, 15 Dec 2026 11:17:48 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 17C1320B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797362268;
	bh=UJ02ZNgxlRZ+p+gh+GUzAmregZVhN/MgVzi99pLOExI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bdERUo5V+Iy0HgMP3D9lSc8gaTRS6m8OTR99tocnjfqKxVpRnzYZFGO2QvTERH0ig
	 f3wityReVLkWRYTxpWc/5bZMlB1eVBLd23MV6bspASTjSoDLeA30O3a+kvCRyE7TTw
	 ZZnlYrvKVP0cBWwA9cTQ0HhUoZs39jEW0/zy6yyk=
Date: Tue, 15 Dec 2026 11:17:48 -0800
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
Subject: Re: [PATCH v2 0/8] x86, sched, mm: Speed up CPU hotplug on large
 systems
Message-ID: <ayGSXCel82tmLhd0@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261019011446.834487-1-pasha.tatashin@soleen.com>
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
	protocol="application/pgp-signature"; boundary="XbXIUWgv9NCHF7v8"
Content-Disposition: inline
In-Reply-To: <20261019011446.834487-1-pasha.tatashin@soleen.com>


--XbXIUWgv9NCHF7v8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Oct 18, 2026 at 09:14:38PM -0400, Pasha Tatashin wrote:
> For live update we require a fast CPU online and offline capability.
> However, sequentially offlining and onlining all application processors
> on modern high-core-count x86 servers exposes a series of hardware and
> algorithmic bottlenecks across arch/x86, the scheduler topology builder,
> deadline bandwidth accounting, and vmstat.

The scheduler patches also help at boot, when sched_init_smp() builds
the sched domains for all CPUs. On a Hyper-V guest with 640 vCPUs (AMD
EPYC 9965, 10 NUMA nodes), patches 5-7 on top of a v7.3 based tree
take sched_init_smp() from 85 ms to 35 ms (mean of 3 boots each). The
boot logs show no new warnings. I didn't test CPU hotplug with them.

Tested-by: Saurabh Sengar <ssengar@linux.microsoft.com> # 5/8-7/8, boot

- Saurabh

--XbXIUWgv9NCHF7v8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCayGSWwAKCRBbHLbp+maJ
pkFnAPoDjHS4vOxds3Jcf++GYkuMPqeFQENBowzSp8ugdAY76wD+P+vfI6uKphVg
A/KX+HtoMrQx1k7+6C5zpw4/YJ5jDwM=
=ZQTt
-----END PGP SIGNATURE-----

--XbXIUWgv9NCHF7v8--
