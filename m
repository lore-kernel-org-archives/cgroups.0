Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937592;
	b=YJUCJy/N/GROhJWEQ6d5WgovZo2rA6f7OLtR7o4rG4Mj0A1Iqxt2nAI9yOk20oWU7Dn8
	 zEjn04NaA+ItMI83pwwdcfvKFGKFmXoBqqKPFrhwdwoFWUp3wM7ij1gw44zWEYtBwmmfe
	 J2Sw0PmU81HV2ZB/PWPw4yWSfC8sVzoTR1kMdTvgSv8rHHwaU6ZJzhfi9tESOWFTnmPfO
	 8wXKhKqhmz66ZqVhwmDXEphu+z4keW+H0XxarM/s6N3XSm5Vnetb9h924VROVl0Gi0INw
	 L6gHcDZgVD9SI/oT1KhGm9YBIPNNndkPk359O/LNat4MAqXwhJ1L0pzry9m8xY7dGVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
	b=cqHjqFWIRZ5lEtcx5zlx4bkJqkouAUwR028gfCBERSQ6cT/vkoE6dAAOQwICo43ARgEC
	 8UcQOvlMw4LkmSszsqNnFemMcAcCYCm0A+jPmtYtmj/VONU75ZD65GuGPPpQpLVlSSnUG
	 kB6tK4ojSux0fMuejobVHYeFX3vGvdwOv8te92OC9UsxJUpw0D6fq42JYC6QZKD5MFrG3
	 XX/bHazggwclMo2mPfpHIKFLMBWxTZLPEdJ2idLsC90vjB98wXeHjUfVvvRcCWFDUOaAR
	 YCaD59b2pGvoh2YmghKhUGnaEvR1hXkH12t5JFGI8mt/SIptoZsu3NO1M4jR8i8pycw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8A3606A327
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 21:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8A3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so154136f8f.1
        for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 13:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937591; cv=none;
        d=google.com; s=arc-20260327;
        b=GcCuEYcHSn6B+m/UqHUTlWmLhPn+ygPNrT4jlC9hBzj5Pc43wznopT7gx0k8C3jk1g
         SL6ncyIlGm7A6f6ijDQVzRg2SOynYhUPZw8T8hGyuLGV53JQZBDVdsgWQqxtCbQqeQwT
         O/N+xR5vwMwjfvaM4zrTRlJoJAx2TpmaTGhysTS1QdBXKTv5P7EDm+W/rdt46Etg65tB
         Y2rZeiIu0sj8gOFuFMYXwvQDPftIsAbGzwtifZt2vycD1+/w1x4bRrZR/uNrPjQkAsqS
         dbpkBiv1AEsh5EE7e8+JAqYPExDGxO1s3QWJeG+p5bfXjhzwEen6dhIgZwdVT+EbAkKz
         5B2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        fh=NOxA3a4vVPOYIKBL7OjmRX2yLz0GourKwhE8NxuCRBg=;
        b=Mutu8f4z+nyPWiSwnRGEYymZugOSGTvIJ2tmMyuNn8K7kbcHl4T3CUa0jObF2hcby6
         Tya/bYseT1gebtcnpsH7nvBtycYnxXpNM5va6k3v9chtVqqRHrXP7zbt37eY8terD1lI
         s2tDg7dJBIE2fcsQ53RX9jLOBwRzhvrozZFW+HMOO1xXxZkA0kfM8gGDGncGWr3l2q9l
         KIBa0RT29TlWfZpLD9KmuiXgzoX4WTcQw8uGjrXi9a973LBFwCWKaZTfT7FpEHO0qCrf
         XMVMeRVcMjDVDeplZkpKyooqRhh7OQEf4Un1AsRxnZeSIFG1pZeT3jf+6xlVJWKZCsL+
         dV5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796937591; x=1797542391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=XQZL3EOwN1ysXu9Qt3oyr8vSzTMAQVLn7QSwrvwjlOSVqFd1poF3ozn4MavMvz3ZoJ
         0EsXiF/mC5gt2Sp5TIqOU4oBfS7w5gixjtwzeAM3s8xKQA3tZlhxv5JkAvQl/g5cSkeg
         3shyR5zaOPH6LKpYdp/egAIUNDhFQX2Se3+rrFccXCp9Nmod5/bUT0TSRdppi3MGwBlO
         6SpWhkbArmLYr6fX1xYCBUbtm3yZd0AGqlIvTG677LHZQmQOAJ2DP0e/qIWnrtgKRS5n
         GDKcwdPx6+RmX/S8TBcvte1UQ9NoseSb6+5ewYunQ8ox31f2WpiS6s2yOOjPAEaRq9gE
         SrnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937591; x=1797542391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=MV3x3ZhtrRspgh/q0E5BmlVQ+JLeF4J0MO6fdDygAH2KlSSqFLekqpp/6ZdIE/1Rr2
         ggmXwT6h1AshnshESDd+7iq7e5Fx/nTnhUFYdEboQBd7EoQFzhO7CWwPkYy0nIJORk7J
         +PLlq+tF1YnkVDx7CTWmVW3VWDpcCmp+Havwdg2OAu2W9A4RvSLmm8eltyEH0ly49m9w
         i+8cRso/Dx9QZcKUbnHk+t8VvuZ3jKsRdZRcqftcblxyQ4s++NC15nxYqoW3+mNgMgq4
         TOBB6exK4OmFXaYG3IHtrA0dNFyOnXE4U9+BcmvG72b+EHhaSQX1YRQrvjD/pSZysOZz
         hJaw==
X-Forwarded-Encrypted: i=1; AL+hErH2Z5Ndi3ZaTP54UGeZcMcyjCwTC9uErW/QcRM+EArOEKU5zhqPumAXYOKPZGPFfgLmu4C2gbpS@vger.kernel.org
X-Gm-Message-State: APuU4Z8sv0jTkT0fqjInIkpz54WzVgCC1EEBk6c0uAmgu/z21cUkjdXK
	lvH7yVgH2uU4EYdlRAgfH4adPXo2mTbqantIlDCtAs43OCR3d2pKcEwiGlkt7scv1RqUn61WKSq
	MUiDZD35B33eRweGxbltrb5s3/T8fCFblhI7WO8c=
X-Gm-Gg: AZFdTZcW/IAqNI4Ela/WYgYrDLZJeptmjx+MirlqIy/+HCURBNoVGSiunXgAi2sp1Ke
	LpbBiiYuDFUjrIv2FcQ7wUKqSxke6KUK5jMWnI1v3FbIBi04/EU5e5tBFaY7R8ye9sKQbK72LTt
	t37pK91s6P2eeS9cR1rsQMYIeKQKKStN4icToZ8IiIy+834b64ARyWm0wvEaZ7VxlfQ4TTHszom
	vWdXKieMq8J/MZQxnQ07lQdc4/qSJp+KuZ6EouluTdFP7VPxtpMcdIRpXd/D7jTB6Ypw+BZEr+I
	3poFzBk2T9ElmmJBHhv6LzkBZ/K29QLLb3IHLhvfG3wffLKZ9Cl5QO++hfVVpQ9NGqr36Px9Kpb
	CO8A91E8eDSXVfVssLT7a73Xpbx+eSPMiL2OUrV13qSKMJ9Rs1MVojhfx0pt7WrJyArysSg4T5X
	pC5x791tfpK2X9qMi2zldJSho0y4kA5ciOYVlFIiP3V7n1w0jXQ85IbRtvKKUdDPj3hovBcyQOU
	yIMa26OGCoKDGIKXD2kFeHBjoH/L5N/cQie2aureM1uwHdd3tuUbkkCZQVxA1qKr+wzpyJ/fq4=
X-Received: by 2002:a05:600c:4e8c:b0:4bc:2633:65a7 with SMTP id
 5b1f17b1804b1-4bc279fdd3amr11000565e9.7.1796937590409; Thu, 10 Dec 2026
 13:19:50 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org> <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
 <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
In-Reply-To: <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
From: John Stultz <jstultz@google.com>
Date: Thu, 10 Dec 2026 13:19:38 -0800
X-Gm-Features: Aa3M54qRPIYIu7CCymqXbUPG3MIA5Mv4VkGdTywOCwmiVFHqvLKnd4ULa8FFjWY
Message-ID: <CANDhNCqB2dmF4sHE1gY3peFVUBJwQ_ed6NpJy9p1BgiLTA=6Ww@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 6:51=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
> On 26/12/09 12:56PM, John Stultz wrote:
> > This may be a little more complex for applications to utilize. As it
> > seems to require them to always have an async design around the task
> > being stopped on a fault (potentially even after UNFREE was called)
> > and having the userfautltd thread to id the buffer and do the re-fill
> > (or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).
> >
> > So I wonder if it might still be useful to have some return value from
> > MADV_UNFREE to signal pages had been discarded?
>
> I don't think this is too difficult to add.
>
> ...but the migration of entires will delay the call return.

Not sure I'm following this bit, I assume it's the cost of actually
evaluating whether each entry is still there or not when marking
UNFREE?
I'll let others with better context comment if that's a problem, but I
suspect its not a major dealbreaker as the old volatile ranges had to
do a similar iterating over the range.

>
> And never written pages would be reported as a lost page (does it
> matter?)

I don't think so, you have to re-fill either way (or intentionally get
zeroed pages).

thanks again!
-john
