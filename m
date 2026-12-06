Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560496;
	b=OGdOB9iekcT0ZSg5KZpjx/edEwG4+xwmWeoRGZBULarIf7Mdn38rIK5LMRPosyKPPPbc
	 8FmiAGilqzbt3Ca9yT+mE0l1NyHoEFv4gyOIvn2Cf0izvlidH3oH9Pi8ewpwoz06F9JmB
	 uPDY+ihS/nJMFA0mSm/M6Is9VcesPLmzu4RmW0xAAMzhg1liKHJgNjwY2ryX2ctycDCUW
	 O5ZYy8Hf9jmZ1k7y2xIYIXAJW6ec37kp739CSwjTtmUJzFijmoxOs75C6oSu90HqtBNO+
	 KfOGfMkRN3L3J+3EN5uaQnkmDnWcMJvLIWAaY7LQdzunt+0dCcMeudUHHs11rrc/+lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560496;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=9QJo2/tnkUN1m1e2iKHsrRQtoaQLvPuCS7H4isUOE1c=;
	b=KQlSr7WPkIOviUTAamz/8z754Cwt7Vfnct5lXvV0L/Bl+x+0HH++wefc0UxfOpVXNxNF
	 PlxJ8+/OOtv66Rhwt65KcpPDe7GDw500MIvKsWphvTPlTry9CyGDiPMLpPHIIypmK43Ac
	 K786230VaOGFPeRMKry/QFvCDjk8/PRtu4/eam9kV4OohbPww2gBIcKyqJ2gFPeLJdaph
	 f/y7kP0UUWn99dKEoJSpMLeuBIAWCpxcQzWlZzsWJsDcRxiAymCLw3AI8Whz6/GyQOafV
	 DT/oBxyWrWuSRKvW0yOSB3Vl8IVQf62LGDey4YS26TrccFf1OzTMnJYi6Evb1pIDsbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c2/dthvA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC69606A680;
	Sun,  6 Dec 2026 12:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2/dthvA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008181F00A10;
	Sun,  6 Dec 2026 12:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796560496;
	bh=9QJo2/tnkUN1m1e2iKHsrRQtoaQLvPuCS7H4isUOE1c=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=c2/dthvATR+LsoetZyhdk+IjsKfHLkCdaGYc+iK7Cye65+Adhms5TOZVlWLix5w+g
	 pjtBGbVNFmiz9qAkXdqXAE3Nv+KqKJyVBGy6ubSvbM1NvuIUR1lIX/kev67dR8HIen
	 VwfPUkpMjQINrXG73u121li15PnCc8dQUoUoLxVZWC9ucFG72ecI8jGhskvsp8hD12
	 LP1rv0KLWObFzFp7d2vykmb+lFiYHZWWo4CDwv03D/CN4Ees7Vo9v1/wd7iBwSehu4
	 rbtWXwLyk3I4iuogBeXc1JBZI0H331qtvrm8JNmv00wuXyZgNRnAdQsHA608aVTbeB
	 aF2FvNfdl+wyg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 30DD9780043;
	Sun,  6 Dec 2026 07:34:55 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 07:34:55 -0500
X-ME-Sender: <xms:blYVax81kWz4fPKyPUIiuUmit09aJT05C7xINVwwksuReWUUXiVjMQ>
    <xme:blYVawhMsGVvDq93z8HUqBzKaP6SnDaokEAcdyKbppMbkxjMdY6EeS7RTNtLySyaj
    aBWFJ9iMqyfVZ9eDk6j1HiGmheWrS6ETPjYICBQR7FdNgL6cOqUeRvN>
X-ME-Proxy-Cause: dmFkZTGw10cBVCgDY1aAcdJ7FC4KC1X7/3X9Y/O0magmqJzvFjA6Nn2NUvkno9AAgnzu2j
    qcZDRZ9mKTbhYbJ4PnzsONtNwdDcdHsL6OI3Xb3SHdSu4/GB7tR3JRFlKf+L0SnCGrVQlS
    HGOq50WaDsKxIyUq0cAqs8OFuXFJSU26ri0l0PRNjzIqv6luTXnH3ua5zYi2Ih07Q6tst2
    AewQFg6SfHIRTtdTZ80zh3OHtI19XMokB0mk94JVG1rfu72set/8LsBWSmP0cVxlk+ZCok
    NkiVR3fMQx3Z5zG22c0RK6i5MAXLpS4WrrEsTh1At83K0QvH6GLjIMwtADMiQzcwVWJiW8
    DDBcYpo6+qtSg34C9XUgazlckCEo/dqf1/CeuaHNsC/BJLuXHGgJI+Ntr7JDvIOFbLT7DY
    mUBhBO2r0kX1OOns1pl23T+nFN5Nsj/g3gQn5mqC1kRCx5oUBiR+LRkP/Sf8kP9zr1CAtU
    YQgng6XDF9ZMgHiiiI0suAUPa5SntTvrkyvQ5NZujFbJk4g9PnDy/n80Oto1Xwq2sPT6Bj
    QBY+Nob+F/IOhK6EgJL3TLMADqcJpz5sOwBMn4Hk0fRJ7dZqqP610m5blSHGRdgYDoSV9G
    wQU7QQaQHUknyI63VEh5zkb1dkCgNgbgqSYgnDW+a/485j/cTmpH1c2sC4bg
X-ME-Proxy: <xmx:b1YVa8GwpQZXOe0075IArmfYwHDWtD5KZIRuMkrz6SjaTEWdF78Tkg>
    <xmx:b1YVa4JTBo2CpGLs465zppG0enoMehyAm0ZS8Y06GvXEgLIdIv72MQ>
    <xmx:b1YVa45jA7SSr3IPUxfNIQHJW8LbZwFpjttDD836PmM9CdRV1jqWgQ>
    <xmx:b1YVaxknkMkUEe7sC9kP73hV9VPn6yTXvaAeiPpbGnWbmaQnv_zhLQ>
    <xmx:b1YVa9SxK1SJ9YNx6vSycgJcCRg6Zndp8lxOlMaA85AxucZYZ2zxRiZp>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id BAD0DF60088; Sun,  6 Dec 2026 07:34:54 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AOpDtXLsHCTR
Date: Sun, 06 Dec 2026 07:34:34 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Oleg Nesterov" <oleg@redhat.com>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Message-Id: <1796557165.1.218.0@kernel.org>
In-Reply-To: <axVANhbORkGcrITl@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-9-mason@kernel.org> <axQsx5oQQZVvd39o@redhat.com>
 <axVANhbORkGcrITl@redhat.com>
Subject: Re: [RFC PATCH v2 8/8] signal: move group_leader into signal_struct
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Dec 6, 2026, at 6:00 AM, Oleg Nesterov wrote:
> OK, this won't work if somebody increments signal->sigcnt, but probably
> __put_task_struct() can check tsk == tsk->signal->group_leader before
> put_signal_struct(). Still not sure...

The last put_signal_struct() frees the leader, so others can hold a sigcnt
too.  The end of free_task() becomes:

	if (tsk != sig->group_leader)
		free_task_struct(tsk);
	put_signal_struct(sig);

The bots tested this out and didn't find problems.

The catch is that BPF programs can still reach the leader in the meantime, so
its ->cgroups, ->exec_state and ->bpf_storage can't be left stale any more.
With those fixed, it's shorter than this patch, bacct_add_tsk() doesn't need
pid_alive(), and the pidfd, ptrace and cgroup selftests work as before, with
KASAN.

-chris
