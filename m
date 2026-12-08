Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751241;
	b=0W6ufXFISr6ruZuQeW2PDgo2LdiiWBlwYTNTmBqeYqlS75eFQ9tfV8imcShKjr3vR++/
	 BPlkrW9uhcIVGYmBavB9z+prywOdscCaLF52J/3W+6IwP51nh3lxM4GxfgFiAv69tt9iL
	 5Lk9FyCRyKfiuW7OD2d7sTKt0TM5rkUnwaXo9ZiU5Hug4TDwabLifdZrUWPj7v1EAEIq5
	 L9LDcMvgOFO7vm+LAV/+gxOLCHGAoz8GMoR+P14Zes6Xy2WW6DLlBOhWQ2TdA+QcvNJm3
	 14WkNN5csBtHzr8K++NkmAeiS6k66G+/0yHW0WLSZ6+thULMKaJspxJLk7zbGEnLcyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
	b=3Q1rTQfw2+SMeLkcfI3xNfmLSLLtUZqzpryuqXV0ycitR/NE2yjh/EFgkH3zkShp01/6
	 4A0thaQwOo7pK/oGW9ZtcKldSonRhX4InJEvLhY52rI1vcxi+pyTO2reMn1ugPF9pCI3r
	 Wa3pJKQ+vKegV1KwINWgDD+XJf7dL57gWiKQbG1Jpl/szq8ZlZywYpFVq1YaWopaEELPN
	 /Pp7pIwnNF4Tg6azvfMP1TciQyamCyujWo1IyekGZGwGPIStP59JWlkJ5VAEomwJifa+6
	 w/ljgoGmcXK5bwW5lAgL5PV9FqRwXTC40aBsWssvMQeBPnz9Sm9MtQEA5H9j40FfoBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fZHmLvf9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED867606A336
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 17:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED867606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fZHmLvf9
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso120911f8f.0
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 09:34:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751239; cv=none;
        d=google.com; s=arc-20260327;
        b=T2QUplzj1FJf2mZ5qKVIL2p0xTPEqY4MieUBYuF18GxS7O3vufqmeCmTzf9ZneLnXr
         bSsNfV7+57O6Jw7SyK6OM9iLl0qP6Mf+BbS9ZEq+uym5NMdCe792/yY+33p4PDEh2Gl5
         FVBHkYEj+AX8ilhEhzLhl19EP2jHYkbT/vmHd/lZGaFBRnFOSXDh95EMhwefiSMk1XHv
         VVDNCuwkHafsN0naUeV5/jBECx/4UAvjlTyC58XDklwY56nhjBB27sLavd//jgBSzAUD
         Dj50v2SbSrld5u1OqPcFPFo3Wp3QKzURbblPnRNHAml8IqB29QfpAoXKQWhYAUxjpSY5
         +lrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
        fh=JLdkc1NarDVpLdIxzSCQP+gNgtu0ruJqAqTYgrh2L2E=;
        b=hnR0IXnL8OSg1Q8LT0nyFZvBZt/07Nr+tm1lAhqw9RyI4QKoMOJZEIcAxoLef+QCdD
         rGLW0cj2I6FKx8s9Gmn+KL+B+XJo98Bh+UaBhpdMQZedTRKpSfB+p237qrcjpYBNweD4
         2e1LPaNmLfz+gf2gaqKWScbEAHylgE0fqR2+YPwOzXrmEahFbswz2Ukx9QNfmPc5Ic3j
         +IziSyBfpx2gSYbXE9x5owsgoXef5dydaLsevCvObaE3LkERijrUJC0rQnnHOyBTaRRZ
         Mhc2rzMCUPKDPOSp7M0LlcUksldpYvu/Z6gYQ6UJY56z6STSr91SZGyaehVO7lagEb3c
         u+1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751239; x=1797356039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
        b=fZHmLvf9ECiFEUlCqMyoyGF+xBgDyXXd0YShAqqdzabriatHvjnVqFIqi2sMlkJlqj
         pjD1LAEuJaOBYw5mvLeX9d4wGZ/ndI5duzZQFSW3klwCm9tmoceHEGQumaZ6OJ8oURGQ
         6lQpAy1Gsibc4md2LKd3ScZqwim/LCDyF0f6ZBbqN1/EdXX9PSTyvUDue43/j2hozJZm
         CgnWpdNg/GqohHmoyKurRlu7VlBAZONvGYhp4pM+s+NI9da08W6536hT9VyWS1t2Sk7d
         UgbKaE07bqORrsmKcXpBvSl3rYDHcmwpXGCcB27DtvUs87mu3vSaShmtIBNijGYzvvtI
         dVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751239; x=1797356039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
        b=HSa2NtKZUOc3lvcRBOrY2E292rltUGunrbqrW3AlJbqfLJtAJxFnx0xflFHlkVi+Y7
         CExoDrZcNuparIRP8XS58cTsggHPgFh7z9L9xT7h5KNmuuavow3RDoEhIKfPT0MYA8Qa
         vNAUFyJd9OC5eefxTSaezLzZs3O5Fvqsg4MoOai/MebUDE6NYxKkCecMdVqJBJcOj68q
         0KWLgTC8pCh8/XbPZZ/DOGEnRPZKJvD2R5RHFmi8yanuNtKBrFVu8y3kwKxg5GSVcf9L
         WdErrDCeL6OdGH64QIOlLtBXESMxSA1/WimxMMpYG85h9XI1yKoznHnRSYhScm8EWtHi
         VVYw==
X-Forwarded-Encrypted: i=1; AL+hErEuVepthJs0RK8FdqtY9UTEdMcoHvIUTjv+tlpI4AsOgyXr5w5+w1MM65XajjxRQopX1kfEiNIA@vger.kernel.org
X-Gm-Message-State: AB4q+uFIaaMmowzMPmMISUPYnhircCw0jtnT6OOCH5BxJrzMawjNqlko
	6pF5ntiJ4A7RRe11Z1Nuox93KPo+LDST+ww+sRTXfS9IhsV1+mUx3fzeq+BdqrEioLnj2kytEk7
	g/AOm00J1SyTNICbqJXTGxK1RiR5qf2+FGVKpJawa
X-Gm-Gg: AZFdTZfbCeWJ9YKnnV/N58lOfd/GBqDuwbosZdIMnDt3++IXCTT6QqaeAFj9y0GZ+Gh
	tXCQK3DxQdYDUlG/pM3Z9Hq5jYEMhmvKJOVy3bW3gOqRg0/yJTbTz7VApy86+4FjzIXQlFeBlEM
	Uv1HWTJLWAkVCGW+sUXu5GoY1u/N7mQ0eorhXpQCa/Z2aBrzRazcpK8jzun+0J7YWtElH6qszVR
	dMXF2rwEBZNmnJDyOB1VBE24K0w0qeoUB2BOb1P8O9xq1RhRAYe+DLtcVG1YIgOcDoTSJAGAex/
	Vh6w/fGZh4jkpZigLH6h8sP/K6NwygPRYCFGiG0g1Gk7q0rjtGvva/Al+3jJ9/ODv4TeZc8EDfo
	bXQPOFrukmVon5hwfeuV2zoCgcRVVOJ4TGkDrIyVg6QSIkdQ1OjvbsvNNksDsTASHvsGkWq3+IY
	1WDWCQTyySfPKmyRQ=
X-Received: by 2002:a05:6000:41d9:b0:48e:b62:d133 with SMTP id
 ffacd0b85a97d-4e03fc97f8emr215930f8f.5.1796751238791; Tue, 08 Dec 2026
 09:33:58 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
 <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com> <179655145461.76477.1081548912221408111@gmail.com>
 <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com> <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com>
In-Reply-To: <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Tue, 8 Dec 2026 09:33:47 -0800
X-Gm-Features: Aa3M54pKcp8wqGjKMRTuLQVDlnBxRrY5gXZcBNzVEQVICAXVgZOED7W8rpEC2Pc
Message-ID: <CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Lian Wang <lianux.mm@gmail.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:23=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wrot=
e:
>
> Hi Ben,
>
> > Thank you for the interest. I will include a free memory watermark
> > policy in the next version of the series.
>
> Thanks for picking this up. I'd like to work with you on the design and
> implementation of the watermark policy as the series evolves. One part
> I can take on is how to keep a proactive OOM within the chosen batch
> cgroup if the selected task exits or moves. If that fits what you have
> in mind, I can sketch an approach on the list and work with you on the
> follow-up patches.
>
> I can also write a selftest for those cases and try the policy with our
> mix of batch and latency-sensitive workloads.

That sounds great! Here's what I will probably do in the next version
of the series I send out:
1. Add an incredibly naive policy which checkd NR_FREE_PAGES every
second and declares an OOM in the root cgroup if it's less than some
configurable value
2. Add some allowlists to target which cgroups are eligible to have
OOMs declared, instead of the root
3. Incorporate a simple OOM handler that checks the PID so the policy
can select which PID to terminate

That would give us a minimal base from which to collaborate, and then
we can add:
4. Prioritization by memory usage, oom_score_adj, age, NUMA, etc.
5. The constraint you mentioned about keeping the OOM within a selected cgr=
oup
6. The test you offered
7. Batch terminations to get back above the target free memory threshold
8. More useful esimate of free memory on the system than NR_FREE_PAGES
9. Variable frequency of the checks to reduce overhead when memory is
plentiful and provide more responsiveness when it's tight
10. etc.

I suspect that many organizations managing hosts and running batch
jobs have built some version of this at some point, so I hope it will
be widely applicable.
Looking forward to our collaboration.

>
> Thanks,
> Lian Wang
