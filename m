Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778831;
	b=zoIPQV2OssmBSOZrOHGtB07Zo7NtuAHFLin9izx++A9I+eQEIOojmwGYc/NNFVy/GMld
	 Fa4PSy/2Wai1NKOtgDZE9j0rx10R79BMnspoyXljUPQkfo5YvadB1DdZJBGEGuwIpfpo7
	 GOI+o+Mvi9ivoVNuCjSxUmFqvWhKxjsKFGFZd9wB3m+Bshh87O4UU8bqjl84S3xFCbVqa
	 q/FTW8ZlhtMqMnnMS3Jtv1XYXhmdF2dzCRKlC45PjY1meuBUKcNvk+6/1FqM4gBiYE4AM
	 EAL5tyk+/RmTIIY7qNdaPdxLXULfGZOx0y1O+rDORxYzZOvYEgy9CbTyl0m3hsFYe0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778831;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sqk29tf7ttwcLdyfJfC+eQf9iXswP7tLRO0EBoeWWwM=;
	b=YrvrixemWcEaXV2bU9LEQp4JZMGOj2WykrYLtr2Dizc2UX42aqWdwzUZNvDKgfk22zuX
	 czbwQkNppVe/rrh58denLchZfRQFibgSbI3MrAmCHeFLc6Cdop0F8DciRJbgpK3rV+6zc
	 FZofzSmIauiSSkzkWkqZL9mepeM4WHIq4eoNRm7gDFZXwFavTKB9kBuGfNOjDX6W6CAxP
	 ZYhN7A1pXrLeQ72F+rDP0kZuqGgqg7/cBszsjnz7R3Sm6Gh4f+Thar6K4p7aoXs5GJbzl
	 KJS7Baz2gjYujXr3GGI7Hj3U4TFo+/luPVKgvOlRnQkS+y6nh2F4w43RixlN9UpcfPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsALUgF9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5D1606A31D;
	Wed,  9 Dec 2026 01:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsALUgF9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D11F01F00936;
	Wed,  9 Dec 2026 01:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778831;
	bh=Sqk29tf7ttwcLdyfJfC+eQf9iXswP7tLRO0EBoeWWwM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nsALUgF9fh3hIySbHb9gU1duEs2N0MNkcSy5xpKshRfw8aSQkdBRqPW15kqYDIXH6
	 0FB8h93gr353gZHn4I7tfU7r5Ykp+w8emPPYt1wJfLwJ3oikzDLYxAP1ZMdShk5DpK
	 qc4qhnorjruI//MEAq37l1OkOFqsTlevt0Uq4BKslqfVvxIoow4aqhLT26jkb3sJG7
	 h6HHZIjtihKMQPvlsRM8LhcdL3sKzGcVpnPeHbuac7yBQ56b4PIzmh2VZvwo8H7MFv
	 rKkqYykXX+thedrPsWjYPMF0z9dwR2wjx0WeaV3r7S8IpmSHucGYe1iPq7FIFcc4wb
	 v5jAFHGHueghw==
Date: Tue, 08 Dec 2026 15:13:50 -1000
Message-ID: <22a2913dc33a3b77a2e917d248fc4ace@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 11/12] cgroup: don't hold cgroup_mutex for cgroup.kill
In-Reply-To: <axikwmKE7NPXTaYl@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-12-shakeel.butt@linux.dev> <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org> <axikwmKE7NPXTaYl@linux.dev>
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

Hello, Shakeel.

On Tue, Dec 08, 2026 at 04:59:38PM -0800, Shakeel Butt wrote:
> After thinking some more, the above loop has no limit. Is that ok? Any move
> inside the subtree during a walk causes another walk. A killed task stuck in D
> state can still be moved, so someone can keep moving such a task and cause the
> cgroup.kill caller to never return.

I don't think that's a real problem. AFAICS, the re-walks are bounded
anyway. A killed task can't be moved once it starts exiting as
cgroup_migrate_add_task() skips PF_EXITING tasks. That leaves tasks which
are stuck in D state, and that shouldn't happen much.

> Which one do you prefer? Keep re-walking or the kill at the move?

Let's keep re-walking.

Thanks.

--
tejun
