Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849814;
	b=bRjJ2an4KTWhU+O49raYEl/z25lynFX48KquPl3TPonha4SBu5LSX0DXwm7Xreohl7fJ
	 7M+7xg7tfZr4LCdTUcMlWlhjerRkkbeNzcSsaQRfY7ef3ctIgUi+UKED0WWzieJrUk5j8
	 smncf0Q2FssssT/Wb6kXJavS0fbYHtyZiCMxXeU2C0QDH16YUsrspVyFBARnW6iX++jxd
	 3m0IikiqkSc13rkk2+8AyJIo0jxPaeyP+nPNXb86T6oaJf0Y1lkyEKM3sG1ZvjqBXnrFC
	 C2E9k4j08miojNhyEjxhguJBhKpSaPmA2ht4Jx2YCrqL0LqDfe9II2AlpQNunlE8haw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
	b=h8KP6h6OFstnjJ7ork4lDdLtynlfUi1TyM1hi46APOnXNmI9/Jvgfy99jRPd9hiZvBmx
	 jEn+dwWd/eENDak3vbYzqnbpS/yi+njmieTvqh+I78MSrrrY6YyaE4zxVxRUz2kX8XtJz
	 CuG7stWbbIZKLX7e/cT0Zqaisc0bUGqcIxpBxpLmrSJzB4Z2wVS1LEXCNP0zdVbBSG1Gg
	 +723SBBsa0LRCrRkzDlaez1MEVThhY93rVOqRYzpMjYFwvQeS9W1JDfEX1ouDZ8N3Yyd8
	 OJWFc3qWOwh5wmVrmilj7W8djq63/utwJTm05DVzE3PmNui9STl7/PjiLmzeykK+FQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81239606A323
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 20:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81239606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a357b1c649so890721f8f.3
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 12:56:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849813; cv=none;
        d=google.com; s=arc-20260327;
        b=JAPRvLVTDK4WHvzb7w/IAKKI2q2w+ZsX3PcO8LpsyMOvimxA2whvT48yNTt1TLFunf
         VlHPpIVXdHq4RJ5pGnJPLg1ic35vcXt2UiRqX7Qd6WxB4G3gnpy/mBGpcbEP3En3yHh5
         BX4sEgWWKHo/0UEFjOi4ovHpev75/KAtpd9h2BBHEg+lN5aNOAOuSlExIbjEjDibxXMg
         2dkWJWxGvp3TX1A5vrIOm/CmEpl6/nySeGML9zPoJzdMDepo5c7J2NLxqzisInVG5g5h
         3vAWXkqsW4x8O99NgerQLDe8uiyBxUjxPyn5bv2ZZ4ohGq2gvOy6uFskrbhYf/Qm7EGT
         VRnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        fh=I8eL3ZxKXT9JNxsnDAcDhUhUc5Jw6bYDV8n3O5+jwC4=;
        b=Z03K2eSsvwJZKmuCBDrDedjKMAuLa87FBHgkeZiX24yLd0GiA37vUE9XQvq3Ju2ZLZ
         WhveKX+GW4fXbWkzvoXmkwNTZElRgmIn6RvESL1Q/xfol9PmkkUO3ODYOeD+7flKJId/
         ZE6ai0Twu//cFJRY3USRgWP9TYJvHZ5BbLmUYBlC3uKLKt3lPANv1Ew4ve0zyTjo3lml
         WtPEwP/6Qet8xih67dvKNkV9KaDTLYQ8LnaYeIg05wpifjWjs/gR7TLPEETBp9f6khZR
         eMONig174E07rIQmtwMN8qJqNRLzWYDpL/VJSnkScFus/oxV2y9Q242HNC4GZp+KTJww
         DGqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796849813; x=1797454613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=jHK6K7WjmKDY7jUX4WSmarFmoJfbZbhWBshNKTX+wTkDfiF5Fc1TPV9OOllRMwNrRL
         q18BXETi07dgHbWWGaEl7AKMZKxHq9XOeDK2OicyheGxDWi7T3FD7Yzm18QqrMm0H+1f
         /i19odcr2Kprm9YOc2Pc7yiMZ7cuCw+RZ3BvIHbBCvYE5yE0gx/1/Q3u3jKxNWrcjNoS
         F9L/TvFW0Q4gDiDOfPEkVo3qXOFr7WuoLPSbxVvfgI3LqCwQ+WDZa4L/tLL+T59i2Lyl
         GuMm3OzT+WIJQjhrDa+irwaVyxKp47rsAkJbuKWpR5pR0e1FTXmv/Pkz5HKnQOdoOP/Z
         gcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849813; x=1797454613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=pDy0MzcTmPa4yyzVyXaAU0f5xmg4k8CF5wr47as78g/TJSWVt9EqcQV5JHA0A5FQsh
         UP5+uIxqdviAZv44j5BLn6up787qmUg2rSsdTAN0OErmKNtHnG9Vd3KFbGzyVWNqTeWh
         2pxU2aqc6pPHCvGS+g5qabQY74OChzi6y1Xfamj5HaSxz9FVYKyHK8ILMp5yPz0DVWJy
         54HL5JOvwckac/r+iUcigD2dLW0kxjyLREVxYtJrmYTwXI9PkncLoycHkhAE9iDAZFYI
         7Xb63i3HV+9zmZbF0GRVgLauuTtdCgXxglm+QeXOhApOF2UjEYTEMJz/tnQ88BkvuuEM
         xmwg==
X-Forwarded-Encrypted: i=1; AL+hErHYo2Q+uQv/9CScQkBBZ/5/hOLYQJsoNLFD1JKaCLurA0afOiMl1XjShvrFYQ35DamxgurdNleV@vger.kernel.org
X-Gm-Message-State: AB4q+uGLkVOuh0QIYnkuL29aPGA5NIUQcVhjRRbfVO2Qx360dvQAf65F
	D86rrWIuU1UcB5rO961jWWtpFu2NpJYWdTJGxamfd43xIolmsakS+0ResdFBzOK0Rbk7TGLeTeR
	2UbCJUmPVyvuaLnfRn1MaAi+3aWeJqa7TDK+t93I=
X-Gm-Gg: AZFdTZf+m5zSGU9Ol3Y0A+BssCcdW6Agw8zgXd7K0uid9XoVmQLgJmCj04UT2xk+Q1l
	0vDb4/TpFCBqlBAHkShtuPbtw1gG1PDCSowwHsfyofNXIsBJFr1z0q1AEzErHTBIh4VopF3ZOI8
	erLVvm39GfpKshGk97YWPCS83prY1D3qLlriOxiTNFFd+18rR/FRVpdybdOYCKqhTKT8DV7PjQs
	h9Q5d80qD38mHdVSMTabOp95Wq6y/OyThCfP/EwnVnXPCEojYqd5qAIrRKiLf36iC9GjDOHBzsK
	CScwybmIumD1QV+CX4i3ShF8ixrZAbkrBGFqpO2JwV7M3S4ao0b7T1YXB/P+4kNMB9V6gHjwXcY
	u1yzl7hBuhl+mYBTo7gHLbKmCZ6tYXFGXSWSWC4XrcCNa9R4wL5ShRCC7XOxKnyFseDT20vvM14
	vLUjHLofgHUttNNJWwGd+Lyot5S/cJtBYmIFZQPOPQn0GhMfP6EgKWdySE1NHmAIATq29fdThBC
	UiaOFHuHwDyLyKO95+h4XkGJ5M2LvkDRrLAk7sIYxeVar6b6fU+B2XOSwClR/YNhJIgPP4jquQ=
X-Received: by 2002:a05:6000:4b06:b0:4b7:75cf:37fc with SMTP id
 ffacd0b85a97d-4e047fedb77mr7690642f8f.52.1796849812470; Wed, 09 Dec 2026
 12:56:52 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w> <20261209183228.1312235-1-liam@infradead.org>
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
From: John Stultz <jstultz@google.com>
Date: Wed, 9 Dec 2026 12:56:40 -0800
X-Gm-Features: Aa3M54qQSDL843Tl_WeqcR2vmInQQ3twCF1P94l5iJdM2U9sVP8VZAR3Lkmoxgs
Message-ID: <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, 
	kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, 
	hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, cgroups@vger.kernel.org, minchan@kernel.org, 
	raging@google.com, ishitatsuyuki@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:32=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
>
> The volatile ranges RFC [1] wants a cache to be able to give buffers up
> to reclaim and take them back before use.  The replies pointed to
> MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
> MADV_FREE today is to write to every page.
>
> This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed

Very cool!

> yet.  It marks the folios dirty, which reclaim already checks, so there
> is no vma flag, no vma split or merge, no TLB flush and no change to
> reclaim.  Pages that are already gone can be found with userfaultfd
> missing faults.

So, my involvement with volatile ranges was about a decade ago, and
the userfaultd work was just landing back then, so forgive some of my
ignorance!

I suspect it might be worth adding some extra explanation here on
expected usage with userfaultd, since a source of contention with the
old volatile range series was around the different semantic modes it
might provide so that userland could know if it needed to re-generate
data.

Initially it was just a binary return value when the range was marked
non-volatile (UNFREE here) if the entirety of the range was in-tact or
not. So applications knew if they needed to re-fill the buffer before
they used it - lets call this the "simple" method..

Then folks proposed an optional "lazy" method where you didn't
necessarily need to mark a volatile marked range as  non-volatile, you
just used the range and we'd hit the task with SIGBUS if it traversed
a discarded page. From there in the signal handler the application
could mark the range non-volatile (which still would return that pages
were discarded) and re-fill.  This method seemed very useful, but also
was also pretty complex to explain and seemed to give reviewers the
most pause.

It looks with this series, working with userfaultd would require the
common usage be closer to the second lazy method, as (if I'm reading
it right) the UNFREE doesn't seem to return any detail as if a page in
the range was discarded.

This may be a little more complex for applications to utilize. As it
seems to require them to always have an async design around the task
being stopped on a fault (potentially even after UNFREE was called)
and having the userfautltd thread to id the buffer and do the re-fill
(or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).

So I wonder if it might still be useful to have some return value from
MADV_UNFREE to signal pages had been discarded?

That might widen its use for folks who are more comfortable with the
"simple" method managing things on a per-buffer basis rather than the
more complex page granular "lazy" method.

Though, I may be just reading this wrong, so apologies for jumping in
with a very out-dated and foggy memory!  Either way, I'm excited to
see efforts on this sort of feature continue and very happy to see
others make progress where I couldn't.

thanks
-john
