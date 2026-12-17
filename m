Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797490797;
	b=5R/J1wRnl2K36NdejphQBPaWSyt6OgcsFx1wdZAK1DJte9lV6x7NPV6KWAH8EMNvuje9
	 UHVbcpJjSI7lWNTDpY3qew8gxHjpWtWlegAA4H9CauWqnu2yTQYzd/ZBbUX0dqhnnpc+1
	 KAtAj81UrauXr2eIFJhPt6uU2GfpO/WO8J3ZVgWSvuyGm4xynILRRqKDvb8jiEd6Ij5XN
	 M1U0r18f2b9JLoTYZr1uqabxYTp/2td8db23yYbAVb9Eh4zu9zLRQI883tVjkApw5oo61
	 XtPIpAR32eU0y4LM0QZ4mI7mxd44Ai79V7YOQy0mO49NhcSnHqX6+OX+i5aFYC7BvHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
	b=2f07zb4dtbc30kPV5KhiygBIbSaOuzF1ItSxwPZJMoKImMKQ6A+GC4XCPTvdEaO1j6eA
	 FjEAZAkxAGTaU1Orn1JoDeeTXiUrvNpU3J1CxGoB1JTceTmvbTcDzEhYI11CuPjdmx2k5
	 hmUjUvLFn8MWGS/CF5UJVL8/PS3RfnUhqU8Eea0DuUeN2HVzP5As/Pi7bMV4BOcexQBgY
	 dXpNu1T+VlMUq1wWL0Zo5Qwru5/WDortqfV6UtO8vbzqJW7Yu/+CrUawfcPkjT+Acvv9j
	 Rz+msNKfob80qtcuSBpVe3WX7+SUHpX3QpQPPxIt1I/9NUAzAthXgADz262/yg1ZMzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwnwIfLO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F8C606A31D
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 06:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwnwIfLO
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-930c0f9c1b1so54766485a.1
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 22:59:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797490796; cv=none;
        d=google.com; s=arc-20260327;
        b=JMq+o1qNwTAjK5g5H24b34VxIN6M2F63GTdflsbRCpk2x6YBkYP295+8r2TgBrks1G
         OC+1v8nkKH72swy1MOHi17o0C++flnsx/iAx4mSTeFNM9sU472dBrulHfEtaDjmBUriC
         BBrKKavU3SzXdu6otF68JuYtwF+xgmoWz1ZzA8gAoWVFBdm2sOwW9xoLqFFE0+7nbYXM
         5XwX+FBBumT87UyT+M/p/DmemQl7PoiylnEKAy0ItUKaji+8rlVHoqC1kMCEmMst/Ds6
         fbPDrdBGBeUwjdPaGlIpzE96OegLPiJpBF8h/6QNLPiDV5lRWB0rGhsaOyYQytCfGyU1
         LbzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
        fh=gC18LlacJ4POM6Ng2SmV9NPcNmOM9EUJBH3KNIKfous=;
        b=KuocV1EQ+h3ZoD7hsz4jMtclR7YYn4yS+yjMvV2gCXA5npbOtfryOy1qaeiQFZiTDe
         lUnhvsh9xVziO6yE053bHZgYQC3Uwd9UR5/wbjTb+3aIkbzSiOgCdo/fSIqMOjaoVpdj
         s4meq+jb+mK3F3DktxXC5dpgo/wqDwnxN3HQjwSFUa7LW0FhBi+n6tEvLZTZN/OBXHd5
         kqA63ycQuTXpewE9YF0LfYtWhb7GS3SyqCnAd6MJhIM5WfLyYiC+lqVwbpIzogVL6bBr
         AzbiKONhzpqkvfaX7jc/tpHWftKB0Q6RK5DV+eADpjjtJ2uWIHzs4jhQ8NqZlb6LfUwo
         MSfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490796; x=1798095596; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
        b=BwnwIfLOkBxiO1qYNXuGkfk0G4WJb8fG04/NXCpdLX1PBgLCpHZCgw+dsy1yUnEKGD
         3Q7cd2KFicOemYj7zQipETn6iDMSGrnjRUv8mk/Mx1drqBbSlFkdx7w2kiHWsSva3FjX
         3kwnShkiut2eN5R1voQdKdl/NctXF8fQG6hRtWYMqCRtK8Ft1EbhyhPOdCX2emA6EXu3
         X9tbdJEEiJqmhLpupCzwgYyCgKG41DPiIsj6rCVMFCxdp5AG2z+TzfqyFWjlUVbuLmwg
         Orxp8Iu2XpD/4LfjPRlchuV1hwEO68uK/4DAA2uY1Gj+j+libL8QrhiGEbNdxQpioMuA
         9k9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490796; x=1798095596;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
        b=PEA7hUxeqM/ftLvQMz9yknX1nTdXtjQmn77L51QONBg3cSELkzbAzXouZ2YZv8llqH
         Ym2cMndKAPW/InOhiLk15aj17vwjshIBKWkBAMHlC+GyVoaTYuKuQjoKBcsA7RIY9VbQ
         JIPA/S9b3iq/Lp+e1Sk3hp6nqFkz94kHHO1i8r9HOTIlEq4QYqVqCTiJhIpIqH31S153
         lelBM1achy7j1+sVHFU3UWOMrnssDjdtQ7a/Q1IYTKs6EOAHiZ3btgK3+qpqkpYT6MgS
         NC2AFAt1vb9Aj8zU8vSSa8U9nN5wgh8T66lmkaPplgZfzWz8Rk/e3cCRydD/x+GT+nc2
         sJow==
X-Forwarded-Encrypted: i=1; AL+hErHlyAYB5YseEENjQbb2gTOUiRgissxb+BZfFXOkZ7XGXHXfn7kZBMncl5cv1+PQ3t5tcXpLheny@vger.kernel.org
X-Gm-Message-State: AB4q+uFsmpzGDp3qS8WpvKXmaVlE/IUmEVbGw9fMGDnn2qhMzTSVDHy6
	aFcNEX2C0gf40PQD4VEDnIOc+8ghVppW6tnuBPt2BVxZqUj61SPDcgvJdD6ncN9F4Ca6Y3G/uSP
	bnGcjxING5snD0fGGWaXqsMrVp3O55Og=
X-Gm-Gg: AZFdTZcir6G4YN60omw9HAVCYpSzv5HX7zxAa75y8Gs7tMlAElIpm/7VidrLW9RpU/q
	AVzfZ++qdcaYI/Nm+DruBIFiAX0VYbUawsAQiXTaIDqu0HHDbypaQl/ZBPfvrS5KJEEMAIeFLAX
	ieURSWXhxcFJExPzr+kLoVlOljGfl8LIJJOCeF5zLkNlkCzAPFNLRG9nlcskAfiVj2Kriqf7I85
	GEHCxfeN/2uhUVmpjFBVGL0bT1LBreiYbjp85RCHWpcuGpjicSNefU0U/5ZYMzkLrjxOVejtDFk
	Frcc0ZxkmaU6iHOH3n5zfQQ57RnHf71RMnUT5G0Ed7Q7lTNqyVflp8XmcyvguRhUFTcykzgEIx/
	2TbHiYUgP7YN9louW87hsoJmzg47yoUK0oKc/fEMa9vRW7fpgB4uK0MLSXLc=
X-Received: by 2002:a05:620a:a181:20b0:94a:7c60:961a with SMTP id
 af79cd13be357-94f11d04eb0mr89865185a.17.1797490795633; Wed, 16 Dec 2026
 22:59:55 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 22:59:55 -0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lian Wang <lianux.mm@gmail.com>
Date: Wed, 16 Dec 2026 22:59:55 -0800
X-Gm-Features: Aa3M54oDHij2_DnZpWIXFDQ6FkQmElK-fdtcJyv9A6n5OOWGjA90Ayc63N0uwWE
Message-ID: <CAD1ZK4bFLup-aPQk_vJMncxaSL+3RDDvoXDL=Pc5tPSPVqmo2A@mail.gmail.com>
Subject: [RFC] bpf, mm: Prefer expendable batch jobs within a memcg OOM domain
To: Ben Gardon <bgardon@google.com>, Roman Gushchin <roman.gushchin@linux.dev>
Cc: Chris Down <chris@chrisdown.name>, Alexei Starovoitov <ast@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ben, Roman,

Would a policy example that prefers restartable batch jobs be useful
alongside the reactive OOM policy in v5 [1]?

Consider three leaves under a shared memory.max limit. A runs a
latency-sensitive service, B an ordinary job and C a batch job we
can restart cheaply. With A marked AVOID, B and C still compete on
reclaim activity and usage. Marking B AVOID too puts it on a par
with A. I'd like to express that C should go first while keeping B
ahead of A if more memory is needed.

I tried one extra comparison in the BPF policy from 09/13. A
workload manager records the cgroup ID of the OOM domain in a map
keyed by the batch leaf's cgroup ID. For a memcg OOM, the policy
compares that value with the ID of oc->memcg. A match gives the
leaf priority for eviction only if its effective preference is NONE.

    listed NONE, then other NONE, then AVOID

I kept the OMIT and task eligibility checks and the pgscan delta
and usage comparison within each tier. The list only affects
ranking. It leaves group kills and native fallback unchanged.

The interesting part was what happened on retry. With C listed,
the policy picked C first in both workloads below. On the posted
v5 kernel, B still died every time.

I used three anonymous memory workers on an 8-vCPU arm64 guest,
one process per leaf, separate mms, oom_score_adj 0, no swap and
memory.oom.group off throughout. I attached the policy to the
parent, limited to 64 MiB, and marked A AVOID. Two workers faulted
in their memory and slept. The third faulted in 1 MiB chunks.

Each row is 30 runs. Letters give the order of victims, so CB
means C was killed and then B. I checked the kernel log, wait
status, memory.events.local and whether the allocating worker
finished faulting in its entire request.

    A holds 8 MiB, C holds 16 MiB, B requests 48 MiB

                         victims           B finished
    v5                   B x30                 0/30
    v5 + list C          CB x30                0/30
    WITH_DEAD            B x30                 0/30
    WITH_DEAD + list C   C x25, CB x5         25/30

    B holds 16 MiB, C holds 12 MiB, A requests 44 MiB

                         victims           A finished   B survived
    v5                   BC x3, BCA x27        3/30         0/30
    v5 + list C          CB x17, CBA x13      17/30         0/30
    WITH_DEAD            B x27, BC x3         30/30         0/30
    WITH_DEAD + list C   C x24, CB x6         30/30        24/30

WITH_DEAD is a separate local change following ff056011e9f7
("mm: memcontrol: don't lose track of exiting OOM victims"). I
allowed CSS_TASK_ITER_PROCS | CSS_TASK_ITER_WITH_DEAD in the BPF
iterator and used it only in mem_cgroup_has_oom_target(). The
candidate walks still use CSS_TASK_ITER_PROCS.

In a separate two-worker test I saw PROCS skip an exiting victim
with signal->live at zero, MMF_OOM_SKIP clear and 9,981 pages of
RSS. Keeping it visible lets the policy back off. This still leaves
a window where MMF_OOM_SKIP is set and RSS is zero but the parent
is at its limit. I saw that too in a separate instrumented run.

In the first workload, removing C's entry before B started or
giving it the wrong domain ID restored the original choice of B.
When B hit its own 24 MiB limit, both siblings survived. Raising
B's request to 72 MiB under the shared limit still led to C then B
with the list and WITH_DEAD. Each control behaved that way in all
30 runs.

Ben, could we use the same job metadata as the watermark policy
you outlined [2], with separate opt-ins for reactive ranking and
proactive termination? A real charge failure still needs to make
progress if C has gone away. For a proactive request naming a
specific task, I'd drop the request if it has exited or moved out
of the selected leaf.

Would you be open to the iterator change separately? For the
ranking experiment I'd start with a selftest policy and leave the
built-in defaults and cgroup ABI alone.

[1] https://lore.kernel.org/bpf/20261209183232.2129429-1-bgardon@google.com/
[2] https://lore.kernel.org/bpf/CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com/

Thanks,
Lian Wang
