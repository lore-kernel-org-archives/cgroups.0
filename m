Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857116;
	b=XIIBlSQwn0RvmV/HRLndfojPDv/2hDAb24Z2QQNtGGy1KYwBjTRv//nrv51Klz5h0jHJ
	 XCymUHKibeZMhf7Tq25YYk/T+RMJOAZ/e0820H2M3VgEO12uOotk7MTtYcMbjKiEaB/Zf
	 /+W9UzsG8qgwrxV1JWxZu1iDbkdRna/wp9UZ18nbQJ1cNqZMlxua2fmqsW67CHrLOtZCK
	 jBy5RTQ06okBj/BEfnk9HnRS9CN5kQUimS8LBXSfCWBKUrJEUSVxEXDisaYio3tfkiUU7
	 xpcaNdDMwON9SumiqW8+MNR8lrnJcvUCXdDIOdvLB36RMSJAEUJHL8drxr60jIlnH1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857116;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UG+JEHSuIeMgkg8y6NTgdrOChHuz5dHGSJUYVkHD6AE=;
	b=wTa8PDZfF1DIcRmFKcNmkO9ZRvyjRAXWX/nkQ9LAKdgUYXLpSYkvuDEpNBiblz/UOqNU
	 WPFcTqmlHTwrAS+MOIXiniT2k7p+0xzeSNUwrufwaegv+i4xD5rFyi7ohj7jcOmvgBEZf
	 f4IQvuA2+6xssNHwIhqLhN1MlEgTDWQiEpyZe9H8ZYaADgH+49DcARlOyP198WMxTpWW7
	 f7PTXerIefNLX4j2RBoYBES001x0c0kQCPCNqtHs5yThcgt3X/nORMewnyK3ml4ujFQg2
	 wzyH7xtD5oVp0N2ghtfBEiMRCFt13nVRWQPRHoLnGBnD9PstYO/bPjslXMNvXePFd+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+pZbJdz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8924F606A330;
	Wed,  9 Dec 2026 22:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+pZbJdz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFA091F00A04;
	Wed,  9 Dec 2026 22:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857116;
	bh=UG+JEHSuIeMgkg8y6NTgdrOChHuz5dHGSJUYVkHD6AE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=f+pZbJdzMd01sajYgq0PW7qeDgBWouO+v1+AvroWzCr45nxxR21WW/ohhTCfAwIM0
	 0oVzQHFFLcZIvORCD6MBTIA4fZvTv+LrNMDc3bNTQgYGOabF5MsYyKX2P0iWuscBT4
	 QV5fZKKClMTGt2XwMsp5/+fgaXQaHWRa4Kw/Yydu80ag8yq3DlHPp4UmZbTtiCGBrt
	 x33won6pluNnFtrmGjg8Q+jugqRoTOeD20ypCsnTs5CfNuwt3FTHPVDfhtxdiWxRh4
	 wrkGe8HHVEBGziLzmir1IWo8FF/TM1JyNRdkEbWspOwSKvvL6YHpaEmgw+ffSv7HnC
	 WQaEsVcPkJ50w==
Date: Wed, 09 Dec 2026 12:58:35 -1000
Message-ID: <c6650a47a4bed12425122cdee7b76a49@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>, Nickolai Zeldovich <nickolai@csail.mit.edu>, "Paul E. McKenney" <paulmck@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, rcu@vger.kernel.org
Subject: Re: [PATCH 2/3] change next_thread() to use list_next_entry_circular_rcu()
In-Reply-To: <axlxEDtIlsvFOxc9@redhat.com>
References: <axlw_LXTGRZynZLK@redhat.com> <axlxEDtIlsvFOxc9@redhat.com>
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

On Wed, Dec 09, 2026 at 04:17:36PM +0100, Oleg Nesterov wrote:
> next_thread(p) assumes that p->group_leader is always the first entry
> on signal->thread_head. However, unless same_thread_group(current, p),
> this is not true during mt-exec. Thus, even with sighand->siglock held,
> while_each_thread()/for_other_threads() can loop forever: see commit
> bcf94025ade6 ("signal: fix lockup in complete_signal() racing with mt exec").
>
> The only problem is that list_next_entry_circular_rcu() expects
> ->thread_head to be non-empty, and as Nickolai Zeldovich pointed out,
> this is not necessarily true in the cgroup code if "leader" is already
> reaped. Change cgroup.c to use for_each_thread().
>
> TODO: update the comments above while_each_thread/for_other_threads.
> The former now has a single user, and should probably be killed.
>
> Signed-off-by: Oleg Nesterov <oleg@redhat.com>

For the cgroup part,

Acked-by: Tejun Heo <tj@kernel.org>

How do you want to route this? The cgroup changes don't depend on the rest,
so I can take them through the cgroup tree if that's easier.

Thanks.

--
tejun
