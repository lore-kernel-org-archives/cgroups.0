Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829145;
	b=jRiEEdxprFocI3iqbegR0NSzt7V8MhWNmCSm/hHukMIpfMgQ6B9CR9tlYJW9JcBQvb1/
	 jsPV40EPvJmL8Rm8u8gt3nB+2avNH+JmkZHiKi8iS2Rdq9UHxkWMhkmJmT+9X4eXHjUwf
	 puaikGPv97j7rh2YBDYBwkerEfrwFXGPgD83MjxAEpyNxuJrburTqgUQXjwKYoSd1mz39
	 cFGjdDfG0gmPFlYolBMpxfS9CibRsY2R/qPaxLJlyiKRKeRgf9Jrwi8SOwOKE0YBe60/H
	 L8Td/6mn7g1qUKxYbiP+Esl6X8Bitixuk4EeKh/nepPp8LrozHQxUhVpC3rD4h355yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829145;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DTjR1TywXgAnV46BZBwfrOhJyucZ/psQ379ZoTjnkKE=;
	b=J1H3WSiWWu/e6kfD2t6X32ib8WPPmaY0+cla8Ujg/jb0V2b5XkNXDP5wgj5VBGPDp98h
	 F0kcMLJSgiCQyOgfP12mQl973rUadzVxQi0JdpfjWCePKJMzUCC3ujnGdWwMP0Que1rpc
	 LF44mlQGSKv9zY2rFjHBOwsI6kVKxoTEYZFTidQeMko6X+Il12OGy4QTvphx2vBXgxLYe
	 tu+ztI4PCcMXho3uU9mibPAOk6VA+G43VUYNkowZR4viDfjOahYQpG/aFlLW+akhwY4Xs
	 KUC07QzmH3LIGuJg007/1M8izVg7icUwityn5ynhhDn+nyzNY61ABHy089aVMgWjzgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2NPrMXz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7F8606A32D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 15:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2NPrMXz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18DCC1F00936
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 15:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829145;
	bh=DTjR1TywXgAnV46BZBwfrOhJyucZ/psQ379ZoTjnkKE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W2NPrMXz6rFSh0Hd1JvP1IrzJuoNnY1tjLoKJUbqeq008C0V+fcUASlG4rTOCyst7
	 yhXzWT1EnftTAn26TXvtDJveGEAy9/tIqKZAesIhTAomkL/TSrUUWY+lKMPGH2tvrU
	 JI4DK/0I13iwc3Z/1lvkZX9fTiN7CZBFFeCmrHXQAKwtYySFZLT/4rbvjJErIFzChP
	 4WGNGL7g8tiG8Aqp0K9hCDt4uttUihDpmugPa5GwZOX5zSYF2SIyrDCoJnjRW1DzTl
	 1j1wvm2vozbddoZOeNwsEuBDQRSlsckl9fkcU4UJf4FCXmPnSu1uBkA0QlJDeytcjH
	 e6Ft+5Kgb+UiQ==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so165067566b.1
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 07:12:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGrD90Qdkn1eVFSFPmBjJuL3HQfD864XwM7VhOax/ms0fLopdcQXA9Ny0x+4FRHaCs1L3RsHrUH@vger.kernel.org
X-Gm-Message-State: AB4q+uHHxve673hEYLGJ+KIZPa5AT/YDAW0QSz1ZSPizzL+JZXdNWsHS
	nW9SuIBc81cg/v20sHmwSelqJa5Sq/eDbzO7Bchlf0b4DAlKLDTlMMAkv61Qwlty4STHKkrBLls
	IAuW+/RVkMjNIBWhty1XF2Pc4PH6uAZk=
X-Received: by 2002:a17:907:3f96:b0:c55:7047:b951 with SMTP id
 a640c23a62f3a-c55960f9ee3mr236492066b.27.1796829144050; Wed, 09 Dec 2026
 07:12:24 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208222554.1468689-1-yosry@kernel.org> <20261208222554.1468689-2-yosry@kernel.org>
 <CAKEwX=N1dwxF9aF+DKHB1f33j_2HJ41L4oLve9fO=dOHMzCb0g@mail.gmail.com>
In-Reply-To: <CAKEwX=N1dwxF9aF+DKHB1f33j_2HJ41L4oLve9fO=dOHMzCb0g@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 07:12:09 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPQUwnhDoyy00nqMG_SN=zinYY2uy9i9fNXROS_GK7tYg@mail.gmail.com>
X-Gm-Features: Aa3M54o0G7QrtRKWH1sG_GTtQ8VVW8YLRY8mRRPupE01c9a5-WndTMqa3-NY1UU
Message-ID: <CAO9r8zPQUwnhDoyy00nqMG_SN=zinYY2uy9i9fNXROS_GK7tYg@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
To: Nhat Pham <nphamcs@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:23=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Wed, Dec 9, 2026 at 5:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:
> >
> > A couple of callers of memcg_zswap_writeback_enabled() hold the RCU rea=
d
> > lock only across the call just to pass in folio_memcg() safely, which
> > leads to annoying to read error paths.
>
> nit: annoying read error paths? :)

Oh no I meant that error paths are annoying to read :P

>
> >
> > Add a folio_*() helper that takes in a folio and takes care of holding
> > the RCU read lock.
> >
> > No functional change intended.
> >
> > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
>
> Reviewed-by: Nhat Pham <nphamcs@gmail.com>
>
> [...]
>
> >
> > -       rcu_read_lock();
> > -       if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
> > -               rcu_read_unlock();
>
> Yikes did I write this? :P

I think the RCU read lock requirement came in recently as part of the
LRU reparenting changes.
