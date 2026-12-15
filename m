Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377709;
	b=FHczllne7X/LljDJy3vEXTGMxaAWyxOjgsmwg6O2C8vO8N/Eki/CFOT5JWvbfQziRiMR
	 ziRtE0Lc/iC/aH7n1YPV5YzPluv15YIAN7ibCmAi2qTg7qDJ0sgRag9OnHVKT5M681wkB
	 if/epYu+ebetNXmndtm9uR+nX1/vh2WhoO0hf1gCFaGaRVeVgTLQugW08iuCXuRMUOjgg
	 ObnxyUTxCcLFnUkQW41fEY/TxC7zpLwBpqV0yicRK4q31E0rnpZa4BR4aDIUeZYTxFIJn
	 3g9bDB268qtfr/elOHIXUgoFenfSrePRmtJgsHC56dMaghYi2KBuYpfD1SVWgacpBlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377709;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i6oqpHe1KMoEMN0WpL3nn7g0QeER2kHSwykmCxngU8A=;
	b=2eLtVbTfXCtIRpOWJ/ExOHi470VVUx74hZbq7Dhx9AccB3oGaz8LmE2JmOEcAK/IcN4s
	 HExNKsWyZs681bCRPawJwYwCYkxrEEh+LB2gaoFwWVHjsF2IZMZ5LsBSqHhOOciIKDy2D
	 IJsq1/mIPknGg25h1ZqRz8RNZ9VCcbfRCEKTrANqU/d5T90HuDti1Y3sMYMOdM7UYecW1
	 68kj0M1zrC2eilfB47Db/nDUyST7DAjSkXKv4KBlGAevarCNxkN1O2zajHmx67+3zMs0t
	 o7Cu7JJmAOStv4nkNGJGuABCnf4H6qTQ0xvm+K93gfVdgxnaZgYF/eq4ApGnYmWZY3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaxd8dYx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BDF1606A31D;
	Tue, 15 Dec 2026 23:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaxd8dYx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7B41F00936;
	Tue, 15 Dec 2026 23:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377709;
	bh=i6oqpHe1KMoEMN0WpL3nn7g0QeER2kHSwykmCxngU8A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aaxd8dYx460DIBB9soJMYFx53DkX/b3VcHoTtn5s3y9oCPSXAuIsoKUPpkB4IOGRT
	 jDE07HaYHZ5vixxgz6FDJI+v8AwsStaGbD+WqtI1i9BjGLwzbkwYYuMBN07XHqBFYw
	 C0ldg0iNyQCxBiLWBKhyDWviyBkuXZaXam5g5ZqX+fG29wn5lbRN/UGEuW+IQLAlsc
	 aZHx05uVI2rVoH+NAb0owqeRkEtGFjpX6rt7GHTuzrIASoL+J9D6/2hnxl9mLeFrft
	 KVultTP3d+y5cgsAlRkew1gY8JSpO5vSxvETxP1hJrKVKyaz9St4WnYKUE76IJzdgT
	 HwC1/5IP6Cdsg==
Date: Wed, 16 Dec 2026 00:35:04 +0100
From: Christian Brauner <brauner@kernel.org>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own
 cgroup membership
Message-ID: <20261216-gewollt-dividende-hergab-6e16e2019632@brauner>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261216-jungunternehmen-begeben-rupfen-5c7263dfe959@brauner>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-jungunternehmen-begeben-rupfen-5c7263dfe959@brauner>

On Wed, Dec 16, 2026 at 12:33:39AM +0100, Christian Brauner wrote:
> On Tue, Dec 15, 2026 at 10:53:29AM -1000, Tejun Heo wrote:
> > Hello,
> > 
> > v2 (review fixes, prerequisite applied):
> > - Use get_pid_task() in signal_get_leader() (#1, Oleg).
> > - Initialize ->cgroup_threadgroup_rwsem in cgroup_signal_fork() (#2, Oleg).
> > - Keep showing the cgroups of the thread in /proc/TID/cgroup of a thread
> >   which isn't the leader (#10).
> > - Mark the css_task flags precise in the verifier so that state pruning
> >   can't skip the check (#12).
> > - "cgroup: Don't miss migrated tasks in task walks" and its follow-up
> >   patches are applied, so the patchset is based on cgroup/for-7.5 alone.
> 
> For the signal, fork, proc bits,
> 
> Reviewed-by: Christian Brauner (Amutable) <brauner@kernel.org>

In general it would be nice to see perf numbers with this type of
change. I suspect it's fine but it would've been more reassuring. :)
