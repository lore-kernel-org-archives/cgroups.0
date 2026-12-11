Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.203
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796979883;
	b=4mjCUnJKj6wZuU3YqJJRW3TdLoaLuD63rT0XjA162eygrVL/rITH5caI5rv6lCxNRa2v
	 MlA4DvkTuiYDLfAuWR6xdzclfMNrqIoywsqjT4op55keHT0Ol2bbhXIy/DFtdMaS4xm+k
	 +7AcS7U16Oz58Q+seXI8iiOxf+vy078FXqbDbqbA2J2GRa62DiYc4UfyQA4fCDy7xKv+d
	 UoYPqr1QzH5C4ib09qJdL+gBrxtpCRQhZdaT9bjinm87ofbR4M8B0uJVfXGXphIR/Q8F4
	 dn77bky176KSnhd0ACRSXyKupGSNjaEEVFTkApWPZ8TRdhO1c6R9tWBNqmiEb/AmS+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
	b=ErfV+gf5NdTmw1pK8wvheEm4CM/6zYfxGD7wou6cQXt+sE6uaRoKd88yClXIUWrkDlXc
	 NcheITlbWQID0wPesC1Oax1rZ6Dyusetcjof99Bm8GEr9DkD60vxGeT6FhRC1g+h4LcYg
	 J2vd43S/Khc8h6lyLOQ4jOFELKgu6qb+VZ3bPQdK96t0gpdVxEz4ajbrcIvHADMq641uA
	 e2mxfhHOe6/p1NAZRZa+mc+5ayh6HHW1LXsXUQC6to3oiQa0OkqMYWzwgDswDuh1Cp//W
	 mjhoRAYglI6zUM9Inf5wYGZvsAahc/bx8X6SQkhB2njL6I03rXegEjRtjyTUQK7phxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljVk4ptT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683AE606A680
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 09:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683AE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljVk4ptT
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5725b4210ffso345345b6e.1
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 01:04:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796979882; cv=none;
        d=google.com; s=arc-20260327;
        b=ERqstyqjSHb/ZyyXL3IU4/KP3+vIiF3WXs6PIGwiUDfBQZgBnMzPoG5pzsiDb34Jp2
         Eb5UxVS8vzUz8nh7c/uYGb1MbgOWfHOHltqUt1Tjo1SFzpLrTqFKrNwobybwRcoJl8DO
         ErcSToioo2tmFT9zKaSW3IS5GJkms7Xqapm2QEuHHnUtpdsua52YMaNfuGoCaysTKH96
         SbUhJgsCjCamu4u7fwN2/A1cqQkW2VmmW1NqVYmi77+D7a827UiCISwHrPNNNM5E6dVi
         zAkWnaf03g2nZqgZC/3g0SD0ZxXe9LjjVXE9G4qOCd7HplopMZpw/IY4ebGCsNFSRm/f
         Rwew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
        fh=5xGgrfwQpnG4hgqKeEz7yDULE6VdsD71235YYpZC2Js=;
        b=YdiV2UrJjOsBc4TqYmYfxS7oG7QOL8RdwV7BMMTS8siEprPbBPHFh7cVdBmd7mrJRj
         5K+dkzUJwRfUwwdcp624zZbUWJzBdWI4eaVviNH4ydPYJCnZ7vneCwjx1f7Ltpo6Ulb8
         5EyqIZiGPw9Zkg1cfKHTVNNnhDU7awIOmv23EYKYOughNbNlvjuQcgLlAOYYhtozLkyX
         Z14FN3eiWe5qJpl8e0mNtvSyG54hgTj8MTL3PRut4mVFkcz7+Y3up84soPfOuxE6itpD
         seugTWyrWr38xycnZhh1nVBjIxc0Ajk9sdTVHEYQnpSu3ponaURz2qCz5DBsyUl1/DZT
         jXxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979882; x=1797584682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
        b=ljVk4ptTTuurZa+AH3RnoDG5Vxv7kh0A0ISrqKQLwRMwujLIsVoS8EJTyKmYZX1Fzh
         Wg/fFIgafGFGjjHXDSgFEt/eaviTkoC/i0qvx79pTBs4e+NWcskgw7PrFs4fWkYU3nid
         xeNV5iSbANfzNeY0ciyfXzFIW89NjNXc2YOiDGDWyI9Jv3vVj4a79ONiAcUfA0sdtpif
         C7q4MUxk14QjNGDtohZ60yYuEBznQr7AeZAru1Fq4CduiBfxUjEDzjySPsmDxo/4JIa5
         uPI9HQHty98H/68c+4yrS018Z2kCOhRNYH+5GoV19dkQVlguxykjC9Gq1cMptrllBrYB
         oKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979882; x=1797584682;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
        b=dcI+IVws6pz2vKVJLoKO4sNdeI0SJGGDAzlxvW6P/4jxOv6WxNCmuHYl7ROPOgjzCn
         PveBwzbgf5TqvO+rWLgh5cx8P/ytYoFuGusOnyF8+cH4iuBbd6f3hMfakQXqlGiTu89j
         GVX7ubt37gqyaU8rcOloIhLlX2xsHAXdkVpYFHpSMh7/uvA9Eunvy2HHn/wNElBUKj4t
         ZcVxGqOh3jt1wdtF2uAPupoXCY9WoIp5qphbUqzw0rpAzdtUQMYNOHE9ZLz/ZPpcP841
         uuuj3lCy7C5Ib9p7AOPc6kUn0quap4+iiOG7ljdpi/yvcs5oltYcTKpnvvm6E/NRw8kR
         BCzQ==
X-Forwarded-Encrypted: i=1; AL+hErHslB7NNrVFDtd1hbT02iWNTVNy4d4VRBAZAscrRcxISwu5EtjtDsxUmUntx1wuYL5Y42JvJrcv@vger.kernel.org
X-Gm-Message-State: APuU4Z92ihI3Q2iSXhvBAZIqEVgZ3TLdPkPbL+HwYExUAKWK33xaOsCs
	E28ZiZFUtlR8/VhJMTTos489JsMiS14My6zuba/SjZ1QSrDdqOXyYWwLrFN/+ZaesFzyN3JSfji
	YE7uH364bh8CENlQKMefoM5bSz19IMz8=
X-Gm-Gg: AZFdTZfrWMcNNB9DpklhqrgHFoahtTDH72j2H6NCpAE+kFKrwGLT6VqGhar983T1YVS
	mHQXOOcAbnJAG810yH4C0DlGZyy+4WQ9ZbKdF874hGUZ6U6lEFcu9GB3rmTC4TDcvBxtsLszKin
	dcVB+FZ+kzTFeqLDYT1WjZu8K8QV7mlvVsbxYOvBB6bISrKD2czySAM7nG0jGwy5UlrG7BRENix
	a87FZ3r5B8IVR1i7hc7fGGhEJB7ZUzhES5zs60L0Mjs+cmeky+geN3H3aGWtcHtUe97rvL53xmf
	PZeoSYgsh4Q1PdOVXQPazmPJAKtF+4Za0YgmKiO1hRCmhCbXGgYV/d3phkJUu5MYKVESWix9/Qf
	7cPUK0gne4+7SLDRt0B+VdHeHw/FmrDU7msAIgLJxcqp1keGLGfrTKJ9NfhiSAAXGSRf2h/ZlbR
	5M4gj9MPgyLd7yPp6FaqRTUpdLNV8=
X-Received: by 2002:a05:6808:50ab:b0:564:5fe0:dd76 with SMTP id
 5614622812f47-57fc6284b72mr2163774b6e.18.1796979882187; Fri, 11 Dec 2026
 01:04:42 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
 <179697482851.480236.883600760611251350.b4-reply@b4>
In-Reply-To: <179697482851.480236.883600760611251350.b4-reply@b4>
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:04:30 +1100
X-Gm-Features: Aa3M54oqpMTqrXLWWe7c3vpsgY65-FQznn8MESswrREPAW3g6J5ndhAEazZNYoE
Message-ID: <CANOyQmEJyc3apGJZqaqRukjAKjPMUsUK0_EAM7SrkER2DWQkSg@mail.gmail.com>
Subject: Re: [PATCH] mm: multi-gen LRU: migrate every mm owner on memcg attach
To: Xueyuan Chen <xueyuan.chen21@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Brian Geffon <bgeffon@google.com>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Oleksandr Natalenko <oleksandr@natalenko.name>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Xueyuan,

On Fri, Dec 11, 2026 at 6:40=E2=80=AFPM Xueyuan Chen <xueyuan.chen21@gmail.=
com> wrote:

> I have an idea to reduce the overhead of your patch. Since threads in the
> same thread group share the same mm, could we cache the last successfully
> processed thread group to avoid unnecessary task_lock() calls?

LGTM :) Will do in v2 later.

Thanks,
Aveline
