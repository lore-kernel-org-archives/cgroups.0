Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964226;
	b=gUOwD7Llg+ZqyBDmc0Qdd0Nz9HSeQ2foQJkoC4mk6mPlnDQcKISk/JTZa/DmuH0d/mgx
	 +7aLpFQpPiG/da47I2HJ56MIgRvZNz4CABL22QabCKxeIF7M9OSU9WeiNRt7SOuZPAva4
	 q+t1h+ob3WL0d44+zImWmhmTnN/UYjbn+R1wxshHU1es6PplesQXubn98kQyKpBsmcD+4
	 8KddoVl4Aa3FEx0yHR6M+mjRKltN8+JK4iwfTDmJq5Fg1GD3TyIo0XbtTe9RtsJLvB+oV
	 ykO2E0civdyUxafGvIHK5iT45UQrw3URpypOiZznHsA1WVp+B/kqGe9pFYltfPBPDzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964226;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uQtWY9zpk4ST9kPv73muwiQY3faZVLyT6SAdoHz9bKo=;
	b=A6dxn/Dqi6/XCQlXyoBdAqXm21sCPaytG0c+KIA9aQFNifeuRkxJ4b/nkHKH62eZs7Q+
	 pOE9jmZxDoV/kA2MSVyUn7db+kJABz1MpcTu2bBD3I1BRgN1RI/gawf8dTjmi6Oio/Q70
	 iRW2Cx5OpLwPFnZNIE/csZ16rQQg4jX1y5cHFOfcqAOj9qNgH6me9ZWo56kEe6LoXpE81
	 n6uff70Rr6VlG6GubGLxZfYtqTvfDlyCi/1KcEPtgThO3rR5X1b6Dpye9LGwp93DayJlf
	 oUarsZ5gvQElj7p4p/Fm05n4SFjMZvE+q3lng10gdEPi2UeVrP4RKOWA8CMJngUHdoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AdLq/eYc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF982606A333;
	Tue, 22 Dec 2026 18:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdLq/eYc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 906411F000D9;
	Tue, 22 Dec 2026 18:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797964225;
	bh=uQtWY9zpk4ST9kPv73muwiQY3faZVLyT6SAdoHz9bKo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AdLq/eYcEgeMpJmucWlxq/8axclUy8t55qfrWvzixwDaO5IoH2413MB4kdCElrdpj
	 jOdhXPVgu9wGxkX8VsYUUKV22YDq0gJyH44scGBYGgkBen3ZQ4W+ThIiNs4+ziNWdr
	 fc2WQ/Ly9W8FAR3Y369geMDRqki5hj2/9B9SvA/LyIbnfiHtK6mDm7qwqj3j/ZL0q7
	 VlQWi3AKM5F8qYVzoI2GZwx+8uKujTmnV91/bUXfDZmcNK60/bgQCFPefwkYUmnC9e
	 cIBXAoEhI8useJ0v63Y0c5x3lyH86Y+XB864zu/OEOwyNX68wuZ1Mx6jTNE1o274O1
	 Exhd6BsRg29oQ==
Date: Tue, 22 Dec 2026 08:30:24 -1000
Message-ID: <492f1121c514b813bee596c1c3b40949@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Juri Lelli <juri.lelli@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>, luca abeni <luca.abeni@santannapisa.it>, Yuri Andriaccio <yurand2000@gmail.com>, bsegall@google.com, cgroups@vger.kernel.org, dietmar.eggemann@arm.com, hannes@cmpxchg.org, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, mgorman@suse.de, mingo@redhat.com, mkoutny@suse.com, rostedt@goodmis.org, vincent.guittot@linaro.org, vschneid@redhat.com, yuri.andriaccio@santannapisa.it, Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: [RFC PATCH v7 00/29] Hierarchical Constant Bandwidth Server
In-Reply-To: <ayJgEA5IxvxB0KM5@jlelli-thinkpadt14gen4.remote.csb>
References: <20261120120659.2e902463@linux.fritz.box>
 <6fef47e08a37079c08806b3c57994778@kernel.org>
 <20261120212418.10221f2e@linux.fritz.box>
 <06f4c157677f99fc5386dba4c9d68cd2@kernel.org>
 <20261123084345.4e24e3ca@luca64>
 <awQTy09VbrDn9RpA@jlelli-thinkpadt14gen4.remote.csb>
 <20261127114828.GS49833@noisy.programming.kicks-ass.net>
 <awmVSkc4T0AuFntw@jlelli-thinkpadt14gen4.remote.csb>
 <4f3afbc84c522f9477d62a35ad01d5a5@kernel.org>
 <20261130133822.GE2668564@noisy.programming.kicks-ass.net>
 <ayJgEA5IxvxB0KM5@jlelli-thinkpadt14gen4.remote.csb>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hello, Juri.

On Wed, Dec 16, 2026 at 10:55:28AM +0100, Juri Lelli wrote:
> Yuri and Luca are waiting to know what to implement for v8, and I'll
> have forgotten all of this after the Xmas break :), so let me try to sum
> up where I think we are. Please correct me where I got you wrong.

The summary matches my understanding. I'm not familiar with the
scheduling side and am only looking at this from the interface side,
where I'd like to avoid ending up with the kind of problems the cgroup1
interface had, so please read the following with that in mind.

>  - per-CPU admission. Cgroup servers are added to total_bw like the
>    fair/ext servers, with a check on each CPU that what is pinned there
>    fits, i.e. Peter's "give each CPU 100%, subtract the per-cpu demands
>    and hand out the rest to the global pool";

I'm not familiar with the admission test. Whatever works for you is
fine with me.

>    Tejun, could you live with a cgroup being either "max" on all CPUs
>    or carrying an entry (possibly zero) for every CPU?

Yeah, that sounds fine to me. Maybe it can be expressed with a "default"
key like the one io.weight has?

  # cat cpu.rt.max
  default max
  # echo "default runtime=0 period=1000000" > cpu.rt.max
  # echo "4-10 runtime=400000" > cpu.rt.max
  # cat cpu.rt.max
  default runtime=0 period=1000000
  4-10 runtime=400000 period=1000000

A CPU without its own line follows the default, and cpulist lines are
rejected while the default is "max". It's close to the default and
overrides that v7 had, with zero as a regular value.

> 2. Does the bandwidth follow cpuset, or only cpu.rt.max?

My preference would still be keeping the two independent, if that can
work. With the entries naming the CPUs, the bandwidth is admitted when
cpu.rt.max is written, so I think the write which would put 1.6 on
CPU 2 in Peter's example would be refused there.

AFAICS, not every change to a cgroup's effective CPUs can be refused,
e.g. the cpuset controller being disabled in the parent or a CPU coming
online. If the bandwidth follows cpuset, those can leave what's in
effect different from what's configured.

Thanks.

--
tejun
