Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310948;
	b=pykjF2AH3kc3wKZ4YjscxJupDqYfLrNS7XNAkFxYc5aRa8Wm6XIg/cnF1P3LhBTf8A5k
	 9hIpeJ/xJZbMwMn3Yz5n+SkyCfxcpqVEwi0fcofQtTmMLAWNao3owvyBik9yojjJGFqQs
	 zNu++ku3pdnjBqLFugFfaCqJegkFHnq8g+D2XSHPzO3vgd6elTwDhVocbzuQhhydxsuB8
	 iyr60Y+RAPTiEFe3yRIRf1vg3NFZVaSskuoynCfk1nS1leOJaMSvQT6Ky2rjaVdQIPz4q
	 pFdwS+h1KN7VADazBlwOacXJxYyOS2OYqS8CBwXNx/oA4dKzufpU6ik9nQP55m2A9rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310948;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JFYCcvjWynDaLhb+xM/dFz9RogHfygVjqGaa9gaOVEs=;
	b=kg640hE0Lh30IqjWWilZgdr999oyycicvQmNimmeGBf2VWG2mc2RSucIjeU2bQorRbEO
	 BIPacq8igVQSDUarZFB5Y/rrFml/yH7svhr3/EIjb7GL7OS3tUXUwTb1oz/TmH9w87x8e
	 8ON4yo7iz7GVAbawvLDvZmmasG28xQ2cB4Zau3bJ4P2YoB/HckCpAlnPwlKV4XANDsiQu
	 KW8iGk85n9JxtO06gkGUhGsknd7GDcnRxGCSj3VsUtodhcc7V3I84Dd//dkuTI3U+3N6B
	 x4kAOhylUdZbwa41GQY4pkKzsA3XoDCYom9ZwgIkD+zVkg4GlxomR7z1VX9eQKd0QYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwpGIV3H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456DB606A33B;
	Thu,  3 Dec 2026 15:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwpGIV3H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36CD41F0089A;
	Thu,  3 Dec 2026 15:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310947;
	bh=JFYCcvjWynDaLhb+xM/dFz9RogHfygVjqGaa9gaOVEs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gwpGIV3Hf9NnL2MywHTgvu0GZKA+af21UCPkvyznzE9QdiWovYa1CqNe3ZUPgn8ZO
	 MdY2HP5CP5rZYhLdHFclJUUcV122LhBKUVBBYISvtj0BEXbjo9tf3TVZdBn56qdDlE
	 cFi4jjiMCIyauqLBIMbWmbqPFvGUfz9QjvRhHQEJkLMOMhcCAo/K5c2ZocoeBWTSdG
	 nRAs8UvFaCDRKcTQyJvXCkgK8cS6Tudk6aj061IAv869aXE8VV9+8VcsRYRVoZS9gO
	 sUB/aYSiFvSpQFI+0Ks2NA3Nm1ro04VS+JCELBNj/gQ9A44hL5xQzzprAVCtQnmUoc
	 JOrxEOd71G4Lg==
Date: Thu, 3 Dec 2026 15:15:45 +0000
From: Harry Yoo <harry@kernel.org>
To: Hao Li <hao.li@linux.dev>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 13/14] mm/memcontrol: do not allow
 charging objects without SLAB_MAY_ACCOUNT
Message-ID: <axGG6GrNXeJ4sKux@thinkstation>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-13-7c680f02a734@kernel.org>
 <axF6fxtwhiVSmpwI@fedora>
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
Content-Disposition: inline
In-Reply-To: <axF6fxtwhiVSmpwI@fedora>

On Thu, Dec 03, 2026 at 02:21:00PM +0000, Hao Li wrote:
> On Wed, Nov 25, 2026 at 09:37:14PM +0000, Harry Yoo (Meta) wrote:
> > Objects of a cache without SLAB_MAY_ACCOUNT cannot store the objcg
> > pointer once slabobj_ext space is no longer reserved for every cache.
> > Skip charging when __GFP_ACCOUNT hits such a cache, and warn once under
> > CONFIG_DEBUG_VM to catch callers that did not opt in.
> > 
> > Refusing the charge here is sufficient for correctness: an object that
> > is never charged does not access the objcg slot again, and the free
> > path already skips such caches via slab_needs_objcg().
> > 
> > Cc: Johannes Weiner <hannes@cmpxchg.org>
> > Cc: Michal Hocko <mhocko@kernel.org>
> > Cc: Shakeel Butt <shakeel.butt@linux.dev>
> > Cc: Muchun Song <muchun.song@linux.dev>
> > Cc: cgroups@vger.kernel.org
> > Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> > ---
> >  mm/memcontrol.c | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index a07cc73acfc7..0eddb16173fd 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -3707,6 +3707,12 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
> >  	if (unlikely(*p == NULL))
> >  		return true;
> >  
> > +	/* Do not allow __GFP_ACCOUNT without SLAB_MAY_ACCOUNT */
> > +	if (unlikely(!cache_needs_objcg(s))) {
> > +		VM_WARN_ON_ONCE(1);
> > +		return true;
> > +	}
> > +
> 
> Would it be better to put this check before `if (!objcg ||
> obj_cgroup_is_root(objcg))`, so we can catch abnormal cases more aggressively?

Makes sense, will do in v3.
Thanks!

-- 
Cheers,
Harry / Hyeonggon
