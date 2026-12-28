Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480562;
	b=ILPoevwa5f0PwTj1y6U59P17E7tglXWS/BZf2YgIJFhaw/DMLQniNY87/peCa0gwNmeA
	 VQgThdyYSWkyfWJlH7m7aSj92VhS9aVVbN4nwGfKheW6JPSgEM/YoLgh/mkKj37fG3BJM
	 ao+jFnKJalkujkbArtlm8NzOP3qpZMLOMnCq5Zoa0VSpX493ggM12Bis6t0MPkJhKQ3Ii
	 jUc0has2pYFv5Qb2ZaKVGXqD0YG/iGOfqxvbtfuLuJLsPylhSY6RZUAe6AcHI9bBbHcNw
	 7qLICdIS/OJ6ZN3Ku+MBOsSazBLw/Yy94F3+mjAXfv5lMEcBE3AufKkfOzNpqF5rPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=V4roHs3tpdcEQM10WLsDNjuTnvM23Bbw8hhUPEIs3o8=;
	b=SuJyoBeObYFfhsVUHV4m0CwQe+beZpPKyG/SlaQGom5PbNOALcFCoUg0b/uluHfn0Xxz
	 fOGF+yrnWy4tRRaY8QLTbFtFlSqIToE/IWMGIm2v8kto2ED/oT//mYtFa2lavsoaf2xK9
	 Y+EdbLHVKzpT0uPAYB+qJYeUVgCUCo0kBiPR100mPX35tnZjhQkEUUqvSQVKnXYtzIUPi
	 XmrKJNjZWe1ycqIm4D79mBYKxfL0BDw+90obT7osYrwGBJeHnb4+6VDlINth3kUMxswg6
	 SrdPt1LH0xabuEgIUO+xYp3e2LontBmp5Mnlp1lvKA19N24epCQ1Hk7KwobHsLy5RmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rkolchmeyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CzMJ5xL2;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED00606A687
	for <cgroups@vger.kernel.org>; Mon, 28 Dec 2026 17:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED00606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rkolchmeyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CzMJ5xL2
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1c68ac7feddso16241531c88.0
        for <cgroups@vger.kernel.org>; Mon, 28 Dec 2026 09:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798480561; x=1799085361; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V4roHs3tpdcEQM10WLsDNjuTnvM23Bbw8hhUPEIs3o8=;
        b=CzMJ5xL2/XIuMWYEJnYcGEWy+o4Loo9C2JNBu2iPl+i8dl3WIVp4gFvAdQa+tLg0Uc
         2E+6XK/ki+EsrSl7bWqS66UBm86mgztlIKQWwYaqKRfGilJudVoGji+Sl+0Ze+cUIeGI
         jwi14eQXje8LjKj+WvR9wbtG461A5oa6KFd30ElVmdnK/m7i2Q0WTVoKsQGTQg12a7S7
         M/ZrKcMjOKyO7V/j5U19qDSMo5/uQi8MIdnr+ogH5VfLP9Nz28XzIw5kLu9ROZRcndvn
         w+vD39NB7tP0Hqys3eR1TC0H0o3k8tVSLs0LOJwE9mIgDlz6j4H6Kyt5Xoc0IUEahR8x
         jipA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480561; x=1799085361;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4roHs3tpdcEQM10WLsDNjuTnvM23Bbw8hhUPEIs3o8=;
        b=oulL/D3gWou5LvvHz5EtU/RJm82e/PhmTHEANucu5K0XGMb6eHqJdd9zKpeXGSpuHV
         pgAhwtwVdHuwq4kLU4/fNZicQZ5iTfAEr6Nmm/z3dQ4DfjSHqcGK4ERezRbXBmhbB13J
         GBXu9RiLZj4eeLKFVrAGp2d/p6bETkUJM69E9i4GzMcyst3PJlf3rCQqg2pqIdgwWIIZ
         3u9gJAOSJEw9Cbh/qAqoBKOKzJctwHKatOvXr2ax3OXxsuM8EzlSGZHq3ji/mVZ2V+52
         2C4WpM3JxsoLF8zRFQNIo3fid8dxrUONxqf1ckISLORO1NpeL4+Z7vRzTHiWsIHqnQio
         E6dg==
X-Forwarded-Encrypted: i=1; AL+hErHgasr/lL3RAQBPIFMczPh70BAXjZdthVF4Nbxd+HI006x0CSd3/ggJLYuhsCks9JfvV8oh3rt1@vger.kernel.org
X-Gm-Message-State: AB4q+uE+dT+nVEeC8dMR5TZsEbMMVShPzXs6VbFElHJSaSJQ2qsAOQ8U
	YLzaxalpml75YhQgjQVmn7nigNjq03EJ9Xk9+UKqQ53ddmSe7BktID4rnqRQyB8vo3RP3NohiTL
	T/JOYLnlUzuPtWNPE+QX2n3Ox
X-Received: from dlbqw4-n1.prod.google.com ([2002:a05:701a:8144:10b0:1b6:208d:e939])
 (user=rkolchmeyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:29c:10b0:1b7:8073:c168 with SMTP id a92af1059eb24-1c9b6883c87mr19429317c88.6.1798480561107;
 Mon, 28 Dec 2026 09:56:01 -0800 (PST)
Date: Mon, 28 Dec 2026 09:54:40 -0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228175443.1531068-1-rkolchmeyer@google.com>
Subject: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
From: Robert Kolchmeyer <rkolchmeyer@google.com>
To: linux-mm@kvack.org, cgroups@vger.kernel.org
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	regressions@lists.linux.dev, Robert Kolchmeyer <rkolchmeyer@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

We hit a regression after upgrading high-CPU 64K page systems from 6.12 to
6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
multi-memcg percpu charge cache").

Environment & workload
----------------------
- High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
- Standard Kubernetes containers under cgroup v2 with small memory limits

Before / after observations (6.12 vs. 6.18)
-------------------------------------------
1. Higher memory.current without a matching change in memory.stat:
   On identical hardware and workloads, system containers reported a mean
   memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
   memory.stat remained unchanged.

2. OOM kills on small-limit containers:
   - In production, a container with memory.max=50M was OOM-killed on ~96% of
     nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
   - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
     container with memory.max=50M was OOM-killed while actual memory usage
     was ~29 MiB.

Reproducer
----------
On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
memory.stat stays near actual usage.

Workaround
----------
Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.16
behavior) eliminated the production OOM kills and brought memory.current
reporting back in line with 6.12. We're currently carrying this change in our
kernels to avoid this regression.

Happy to provide any additional details if helpful.

Thanks,
Robert

#regzbot introduced: f735eebe55f8
