Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066039;
	b=MWtYTVgNPgPTi56ajaEfUSt2t44ExJFn5JS1zr1me1iAXZDL26nKXByvMJtVN+jba9zJ
	 jyZre5CgDws2+IxnfPQZaq3GXvVhCvonbwSKZiwOol/53uUrvc7QXyobGOCbAJBn+OIc1
	 Wb+lCWwqv7YeYb69e2AUtmtrNLdn5ZJv1SoFw0cQ+qTe1lvLn66p4A7Bt8lJY7rNRixt8
	 zbl8zUfdezTCFdBoOamNm4Cnj6UeU6xta6OtxyqrA1FJevBNjJYMICKMHmACPrwCD+ZVq
	 4bPdUjPLoq44O3p0YStCwL6GJg5fHGCYz4U7xSSorfL2jmPlL/ASp7tQWmgcpkQPuzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
	b=MdSmdmgo+b71oXcvvsQBy9Mphs5UebSTyo8OF5QqwOlocmoTUjY8rspGWXBgIDyQVtpx
	 nuLRsm2WjtDc6GooJNoTVbtn/NfjU+Ec21XQufFy75BRI3CytN7H6gz/acWVDoH+1mR3Y
	 fO6PtrURA6ueSv6Ha4D5NcHDE1FI8jnvpL/zy6pyjwnixsVliCakAK0WQqgANh2djsxR6
	 POekf32hRXmGpuU9apz+mgFzLDRh7rXBZDW7K2rcgGBRTRQ9qoFg49EixZ/1uPYVke436
	 4OXGlyeKr4+PuYAk2oF7RKyTmW9sG8gXW822MC0+VT1H+owOMAEMxCeRHX2XfPzYCAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX0SQAVR;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EAE606A325
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 09:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17EAE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX0SQAVR
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1114721a91.1
        for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 01:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066038; x=1797670838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
        b=JX0SQAVRecVGrGAu1E9TqxH2X6cKLaZ3ZRuuPxA6pj25tw5IYGaGRWx4RK6d/+TAxr
         BsW92cCIMxlbg+LJlJvVWu1/6ORPNLmLuzMk+jEf11U9rj0NFKUibnGRWl1vYO1a6RaN
         7C6ejyyRp03wd3bUdsUiY2aacHcVgTNjXqWSRz1jCnC/RgiSySf6XFq4FHHxOFZBSBPg
         AGRmPAQ+wHRuk2Z+4CN3hqQd0vd29BA/e65kySRwFIJC5TPgmkfP0H9jDpYMTgvygit4
         xGW6D71x73OwY0c2UAS+YV5nMTK2tTPTrDvXyegWbf6l+4zjlE/kzmGOvCSZmMDsJREL
         3kmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066038; x=1797670838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
        b=nFTDA1X3m9uI2r9JN1guHRcAT0TMMgQ4X0u0mRmx0NXQfIpP3QfjaqZPQzqraqTKOp
         sAXaI715Ba8nd613dmc6KRLruumfCPoqtiMgG1bvvErp9MYWM6xjn1U9Si9L/HPefOL3
         4QPyFuymOqIjUI1UKJulIYFEWbtjo2PDz6Uvib10/v79XAK+D816f6vGL4ra/RdFhuAA
         rJdvEvj5TLFC+eOoJp/bLm//5Jg2j3yfRwvSsnYzrzP1TehqRWyRKbRvkXxdiPK168NN
         yA6D0em6Avd+iw0X0Sg5FRboPcXEdScskFYxXZWtgeqjMPa6yLQ+we6AeJQR2e1pYTS+
         b2+A==
X-Forwarded-Encrypted: i=1; AL+hErEzmrpxfcyyNvNLXd8p8BgsHZVIOhiOgPILtaT6O2+N/MBBXZL0dOzs+1B+Au5L4ilCWN5FUZHp@vger.kernel.org
X-Gm-Message-State: AB4q+uGhuIklDD2MrnlKe14MBriXnKLqq0LsKABL+iVOUMBlXQFpwySE
	aWHRCs6WQl9I/FbEZTNqjh/Ph1kCZJ4Iq6xSFuIrJthvYDjMeg6A7+/H
X-Gm-Gg: AZFdTZeXnJ9FTRGhxFSv1csU74Y66bcZi5GDT5U1VMoJRyZZrJ1Dw1lZMH+qAzdHbVK
	aWCpOUe8Y+l6Ypl82GvsmAXr34bxg+yTTc5a0U0TIzRdIbAw1uwYRM5FcSeM2/jYyqmYR/ocXbm
	klJZqMVG5QuIOtBVr3zynKM/wXFFopyqv4jWoHU7sct0JRmZFjAEI1+Ql37hbJZHjLJSmkRWDKV
	vOc+gsTcgrTuEi9Od4atlBg6fnrb2z21INLdyjGsqxU0E2raQe4vGd/UuIxOJkSKYreuPDkS+wQ
	URdDTJlhCZ9vh4FXVMTSD65VlqMFFkk8v45KYkMdd363JGXqWWYcxWz4YhhDKzUj44WtVuj77QY
	mN7jPks/mvr+mFGyJ9c0VVt0D1vMlqTPaQP+f2BQKE4hDU/1EVmXAANVGh+6AkRkG3+1/NxEtve
	5ksDifxMTseFSrjd5cmBvfSiPvx8kgjBj/768+ExyktSCxvNqM6+iIZyxCm6hBfGhDBveJfQ5Fg
	aCm5giSwCcv7bqeTrp2XyoKoSJQtpE126Mn627U7O5/4Y/Rew0ySUxYjXzAtLomQCn+jnHNN8/K
	UPaaotU+WOFMTRDizDNQadZRN0TGKt/q9LkTwcfDLca5/Hg+KPBrPTuH6i93fGQ6tfU=
X-Received: by 2002:a17:90b:5247:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b8ea001e14mr206847a91.24.1797066038335;
        Sat, 12 Dec 2026 01:00:38 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm4495919a91.0.2026.12.12.01.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:00:37 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: tj@kernel.org
Cc: hannes@cmpxchg.org,
	mkoutny@suse.com,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	oleg@redhat.com,
	zhanxusheng@xiaomi.com
Subject: Re: [PATCHSET cgroup/for-7.5] cgroup: Give processes their own cgroup membership
Date: Sat, 12 Dec 2026 17:00:33 +0800
Message-ID: <20261212090033.2034608-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Tejun,

I ran my tests from [1] and a few new ones on f7169534fa0c and on its
base 18bafb4ca447, in a 2-CPU guest with KASAN and lockdep.  The
process has an exited leader and two live threads, and one thread ID
is written to dst/cgroup.procs:

                                      base           series
  dst/cgroup.procs                    empty          lists it
  /proc/PID/cgroup                    src            dst
  OOM in dst                          no victim      killed
  OOM in dst, oom.group, another      only the       both
  process in dst                      other killed   killed
  OOM in src                          picks it       leaves it
  test_cgkill_exited_leader_migrated  fails 5/5      passes 5/5

Also with the series:

- When a non-leader thread execs after the move, the process is in
  dst before and after the exec.  Base has it there only after.
- In a threaded subtree, /proc/PID/cgroup shows the thread root and
  /proc/PID/task/TID/cgroup each thread's cgroup, as documented.
- With del/ delegated to uid 1000, uid 1000 can move such a process
  from del/x to del/y.  Base fails with EACCES.

test_core, test_freezer, test_pids and test_memcontrol match base.  A
150 second stress run of migrations, controller toggles, exec from
non-leader threads, cgroup.kill and reads of cgroup.procs and
/proc/*/cgroup gave no reports.

Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

[1] https://lore.kernel.org/all/20261124033547.2373352-1-zhanxusheng1024@gmail.com/

Thanks,
Zhan Xusheng
