Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377624;
	b=VmUo9LZjLtidaPJD4ldYPZ8475Ghf57XIt2kAS/nQOs1lNCEFwdUqZSZI+OwUEvA0Rnx
	 9Ya5llr93mogXMmcRSocIlpZjBuhlHdrGKw2t3MYk17N5USjWMBn1KdUCnehTC3+bAvaq
	 WVCG0fx4BMGuSO6sfwkzSHRbFI9wAqthhLhbjRIuODc6iOx3qr1wVOFsvP8rwK2q79Qmj
	 CV7Xrsoq+/kaYxQ4W7fzBWM8ok7lkC9YSyj0HzCcQVkL8XtLXxcB4zkpHUqMxyf8mB0sB
	 H6b+V4evlqExE7mFjDhgnkH+TJX5yML0B2h1AzHzIt+4caW6QpBTdUegys0M3wWdJXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377624;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vy1xGW/BEi5orVwB852rJed5aFtufU64i0uiX4Cnu4w=;
	b=zSyozTFqyoI8fm6ElzP3lzxOMNWDgTkQhC1T9O7rDWW1DaYeY+VdoM6N157tQHtbzQIy
	 5PV2giiX5FNwNy3N/jTQvWkDaFKfHiVPj9NUDKH87b5XfpjFAsAwukygHNRC2GQZUvINM
	 bvEoaF+2XA/kmkHprTTiyLYVVzc5aNJiDJPDzo58+KjisMnKmQRQTV4JUjO8RQ91jnJbt
	 tjoQY3amls7Y9jI9tFQVCp6iDAJbelFPTKxz9LiIfFYsx9qb7VJsuUrihspXkE2PImTie
	 39kbwEIoXqmOcfNZM0vjhLWu8rZQ3OMLBaoh6yPV4VtknthVyKCrxSkWyURTjikei8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRfxoqc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30506606A31D;
	Tue, 15 Dec 2026 23:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRfxoqc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624E61F00936;
	Tue, 15 Dec 2026 23:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377624;
	bh=Vy1xGW/BEi5orVwB852rJed5aFtufU64i0uiX4Cnu4w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PRfxoqc89DZsUzl7oc/FQs32YtyweMc3eg07oc89l7SmCboIYILt6hV+cnQxbuaWz
	 EawK7RjG0e8hs17aShwOxsJgfcnrZp9GVxgYx8MrX4jKtoO8/udxMuj4rISUNbrU+W
	 2FvUPuJmZKLl35Ud0ZW4rEtU+gxMOxGACerV52bSfmi57Kh4c4SZpX5wj+PsMVhcHX
	 cAqq4m6EjdlT3iUHxUk/+CkyXF5aWCLmaX3Exz2NawLCWZqj9xtTxHzXI+XD1/UDkJ
	 Mki8XcX9OHgrtBxi+Tzfzbh+5MjDKYaQ4JkjNdwIKqHIwsNtTbfgzKlfLu15niy15+
	 L487db8Non71w==
Date: Wed, 16 Dec 2026 00:33:39 +0100
From: Christian Brauner <brauner@kernel.org>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own
 cgroup membership
Message-ID: <20261216-jungunternehmen-begeben-rupfen-5c7263dfe959@brauner>
References: <20261215205342.1042564-1-tj@kernel.org>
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
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>

On Tue, Dec 15, 2026 at 10:53:29AM -1000, Tejun Heo wrote:
> Hello,
> 
> v2 (review fixes, prerequisite applied):
> - Use get_pid_task() in signal_get_leader() (#1, Oleg).
> - Initialize ->cgroup_threadgroup_rwsem in cgroup_signal_fork() (#2, Oleg).
> - Keep showing the cgroups of the thread in /proc/TID/cgroup of a thread
>   which isn't the leader (#10).
> - Mark the css_task flags precise in the verifier so that state pruning
>   can't skip the check (#12).
> - "cgroup: Don't miss migrated tasks in task walks" and its follow-up
>   patches are applied, so the patchset is based on cgroup/for-7.5 alone.

For the signal, fork, proc bits,

Reviewed-by: Christian Brauner (Amutable) <brauner@kernel.org>
