Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860598;
	b=J5CzNbVN0m0CIyrRdAuDbtWxZfb65aULam8UoAj1NmipVcU1b66oFnFsT8twiBMgSdm6
	 oZfnThMM+FjHdFGYFIPtTOu+/21UmcxfimyetjZcJ6FnYoxBhG+7rI/SEgU3abmH0A48e
	 LGZjAsIvckqpchlW50XoBCrTM/KRTDorgkNH9oIlkIkUx3EPJ3gjQrrDd0Mn5DJVIz5rd
	 CP+sUNAyr9XBJOGfHaiLDERKKqYgGs6gQUhoo0oCFL9KZpKXZcqGm+XjFCylnHclXHs7J
	 aJ0ynZ/s8NBwGoptBfBb0PeYTpABQ2XngtxgDUphr9BE5ETzWzzJE4QtNU0/CjF0tVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860598;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tmaVHfz6t8Ydl5CNkSedCHnBqExwdGVujZi2Et3GmZM=;
	b=YPd64/f1h45GwxekdnoGQVCzAZevXmx07Yb3qVJdZ6HwT3cpc1r3PM8HnQCJoOO5BnVi
	 KgJO2kzlYTHZLPmztNRbk/d9ZREn/qrdQbhK+rO2HGvD8zPA7D3rCc45CXu5Ah5RnCOi4
	 bPcaf8V1pw9HuWoSD2yRPWJdkoHpdvibrAZCV3tPXcTZ+I70Cq1tWKWT0uFNASIVpxUOH
	 fB39lXtxvxAa5izDadaBpboe2F1QOHTTbieC3n8H/3htWyNFiNrSXg/xmu0itQTT87Mnw
	 j1WA4qh1ADIOExkZtNBzzoU95Gnm6PHrNO93/1KLjB4L049gcKhhqpy4qXvfJ9x4KXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlIiLQx2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D79606A31A;
	Wed,  9 Dec 2026 23:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlIiLQx2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07A271F00A04;
	Wed,  9 Dec 2026 23:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796860598;
	bh=tmaVHfz6t8Ydl5CNkSedCHnBqExwdGVujZi2Et3GmZM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HlIiLQx2P3oF8SzA8FlkfnUyzebHKmGzDkwzYeMqv66R821S38maJYbjNFRg5EeUj
	 vtFVB9N1X9lHoNgkPGxQecfNc8EJBiNbDdX2pElWhHh4zr3HsvcZJ+yqvrMa/t52qh
	 TpIq4kUi7+WhxOaBQ+dllc9fHAF6ZTj4TPp+IKU+Y2uKDjlykbf0iMECxxt2/l+khQ
	 FXGsXxoHKyh7PP5HX/OL73GODsDe4ct0rIa78Z5olyiHZ7Oxq7TrH15ntLrMYm1hTk
	 Z+wpdU2Z4qxkLnTA2MSW7ugIzwcihOiRnEzkft95UA2usOtYGr1e9TyB26M0VZ2gbG
	 zaUI9NrzYiSvA==
Date: Wed, 09 Dec 2026 13:56:37 -1000
Message-ID: <4ab6be5d4416b652b8b9c78bb8af994e@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Mason <mason@kernel.org>, brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev, cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] introduce signal_struct->group_leader
In-Reply-To: <axWGOnzsTXMjcyRj@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org> <axWGOnzsTXMjcyRj@redhat.com>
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

Hello, Oleg, Chris.

On Sun, Dec 06, 2026 at 04:58:50PM +0100, Oleg Nesterov wrote:
> NOTE! the patch moves cgroup_task_free() from __put_task_struct() to
> free_task() to ensure that signal->group_leader still has ->cgroups
> even if it has alredy exited/reaped but there is another reference
> to its sub-thread which keeps ->signal.

A heads-up as it overlaps. I'm working on making signal_struct carry the
process's cgroup membership. The leader stops being what tells which cgroup
a process is in, because that goes wrong once the leader exits while its
threads live on and get migrated.

- signal_struct gets its own css_set pointer and is linked on the css_set.
  It follows the leader while the leader is alive and stands on its own
  afterwards. It's unlinked when the signal_struct is freed.

- Process walks (cgroup.procs, memcg OOM) iterate the signal_structs
  instead of the leaders, which needs get/put for signal_struct outside
  fork.c.

Where it meets the above:

- Whoever wants the cgroup of a process can read it from signal_struct, so
  a dead leader doesn't have to keep ->cgroups and cgroup_task_free()
  wouldn't have to move for that.

- cset->dying_tasks, where the use-after-free sashiko reported is, exists
  for process walks through leaders. I'm hoping to remove it. That depends
  on how CSS_TASK_ITER_PROCS is kept working for BPF, which isn't sorted out
  yet.

- Both rework put_signal_struct(). If the last put also frees the leader,
  that's fine for the iterator as long as it can drop its reference in
  process context.

I'll post the patches soon.

Thanks.

--
tejun
