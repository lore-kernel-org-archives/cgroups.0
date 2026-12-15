Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376494;
	b=illO9u1kxGeQ0yH/qXG9pYDH1nF8H4EU4DI10Z13aE1e4xXbM6joSFSirGqIRyoyFpfe
	 RieIfAv8jJSet1R4VirLTlYMn132ziNdSG+meu37z7d2hQJtlp21iC+W6UdHdLbrFNkQx
	 WPqYbtm+xRnYkwiN4lLFvZdS4NpvStAeuomdNXR101kXT3OWApvPts8k4uPRqWgMMR0Ti
	 mTnj41Lf10AxzKRIUibgfGOpvJcJr3DWJgUFQNS5NpGlplI1cJYdM0RgZxxAv6A2QW95h
	 38KVfqILK6Jf3M34p2G/3FloBQVPLHTY+s9PQme6BDrvmvhQDROA9BXhPeBvM7O93kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376494;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=f/hjbXaPHd/B18EPY2TrM77Ahomk6LyZH7CFoul7KQg=;
	b=KLn5DInsGWagckLunGBkqquJgxB3Ns9a7o0Mu2WUNqboNm3zbxGtGa80jHk4W8ajQYXg
	 webXo9QZB4iVwufSIwbc7tMvPdgLbv6naLzztQ5g4tf2H1sHolLubBiDpla5xcqvLzHEb
	 GOHqfRx0iUb66j6lz380SGUGDMNd0Ao3N6m9kiKZ48xJxk8nqo6OBDM7SCEv7dHMpouLM
	 +Ah8tmv+7IUAq82TkNjzR6hrd0aGHg6rL0I29rBz4vfYgxNtApdgIbA7G/VI/GGvGNdpA
	 WOtb7hYodwWunNn65G9Ol6B5bQwB/gnZ7O87bQn6EPPXv6TWhwAlaCY1ZVg5UFed+Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L3yEoRv/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54835606A31D;
	Tue, 15 Dec 2026 23:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3yEoRv/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 629FD1F00936;
	Tue, 15 Dec 2026 23:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376494;
	bh=f/hjbXaPHd/B18EPY2TrM77Ahomk6LyZH7CFoul7KQg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=L3yEoRv/XqDurTDudoTQ+JSKrpGpRgY6ShM2tOpvp++9emX+2P4sRdygTxSVdkWwn
	 6ls2SKOMPQrcasyyL8B2sTvQLTOWb1tG4wr9m1F2jfZBpe72JACr0ZpBqXmNcREVhr
	 KOervQEMjZBs9+291ubMsy+jsNABLA0rsJCIfr8huKDJxmW7HUwsJ5D/06E5+aNAco
	 Gi2nj2ihJMArtnhI3M1ibz1cG240jPjjdQvOvpdViu1wmoYUhzGHcuN+qTXZM0siYz
	 IQaXltWCb9hCbpogo714z0e+GRcRTiHiWAfIYfmzQGW8XPzDpP9/dvNEk2289pXdNN
	 dbqFdMn9a+ctA==
From: Christian Brauner <brauner@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>, 
 "Paul E. McKenney" <paulmck@kernel.org>, Tejun Heo <tj@kernel.org>, 
 Uladzislau Rezki <urezki@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, rcu@vger.kernel.org
In-Reply-To: <axlw_LXTGRZynZLK@redhat.com>
References: <axlw_LXTGRZynZLK@redhat.com>
Subject: Re: [PATCH 1/3] rculist: introduce list_next_entry_circular_rcu()
Message-Id: <20261216-verstanden-murren-kraken-5d0a84312c70@brauner>
Date: Wed, 16 Dec 2026 00:14:50 +0100
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-61706

On Wed, 09 Dec 2026 16:17:16 +0100, Oleg Nesterov wrote:
> Add list_next_entry_circular_rcu(), an RCU-safe version of
> list_next_entry_circular(). The next patch will add a user.

Applied to the kernel-7.5.signal branch of the vfs/vfs.git tree.
Patches in the kernel-7.5.signal branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: kernel-7.5.signal

[1/3] rculist: introduce list_next_entry_circular_rcu()
      https://git.kernel.org/vfs/vfs/c/0e38d5e9b179
[2/3] change next_thread() to use list_next_entry_circular_rcu()
      https://git.kernel.org/vfs/vfs/c/2d5e6134203f
[3/3] Revert "signal: fix lockup in complete_signal() racing with mt exec"
      https://git.kernel.org/vfs/vfs/c/67f6fda0dd09

