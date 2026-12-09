Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804602;
	b=LCYDRT+GTHzf7JVbDYsIxQcIrGtopvSfSBCoW6N1ETcBw5fDrdthUMjyIa+LVt31rD/o
	 srYMRZNx/iUxZO5i4P0fIpeUfghpl5GlhWf1v+exkcQD8jPZyvSlZ+vZ2wMyVq23FalyG
	 Mqo1wCUKhVmoqfFC46L+SYgzUWhPjbk5KT3WTq0LJxslfDawyqHVMij48fORDQjEb2JAj
	 QJZ3sRpSObaAiGijZEqV+5v/x/reNDQL4b2GkUC5WjR+GkHclISqnKVjAsl9iQi5dElAA
	 G1rhTMUK9Mm9TNP4aPD3zs4or1PhabfdFznWy+WaoEiGOHjP7uYh/ctwf3aIL6L9ECw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:Received:In-Reply-To:References:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
	b=D3CwLc6ni9LtD9AdzawVLjtwUFfoC0ZmuMw/503R4aj/yGV70H8cVUQd7FTrAdwkhoSD
	 0csEKvJ1MAx0QmoUvsM59NiqDNlhWpnVVQ1S1OKDs4We5YtVRm+33RFTFSoYEDDjQ7H5H
	 KJY+J7/2KJursYAcWNY0/UudaLzQHgRnQjTq+8b5U5lcFL32JZ8/2l7/IpxOluFS0YoYP
	 wcVHRt9VQoU0IW8mQ1MqgOXHHwUl5GiaLbV2uPG/xwN33jzwsWJwRewsppCyoDrWklnx8
	 JtiN9yUomh3uOHyXLLJ5wn+rkJygw4KvjvDXb6XmUL0QA6fcxPRXzhgB8bgyONQtkmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zkGtxL/R";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35478606A336
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 08:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35478606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkGtxL/R
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d556c05dso22030626d6.0
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 00:23:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804601; cv=none;
        d=google.com; s=arc-20260327;
        b=O7D8NiyyBtaxOErs2OpoUqa3EmQgMbhmfSqdWw7I5NtWF2fgw3j/0capsErz5eZSlq
         fwDJyg7sJfBTUWEesu0s7BiTookvgx3B2wtNcT5cePs3KO3+ZfWQWPmPf1RsH3K7miXz
         VHPTMT6g4CYymPNOO1MDXqGVv8UAjMaXHuShew0meYMevZzW3EgD+9BOrH51QQO+Tf97
         wLn6b21nyiKAuTCRxs4R69Ls6/XcP2xuV1UlmqRLE9ppcmGyTNWt8P3eZvmgMmyuTyAj
         yEbkL6w6NWSGi044XJ+tKhLXEXswpd87Z7KxJEIP2mdad+LTVq/OipZlwGsiqr2dGMN5
         ESGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
        fh=EtimvP0/9R+SWD7iOvVNaNuCP50L46JW7w8dfsExv9w=;
        b=cVDXpu9nYISllLt3KN3Hfp89hagrbeJnwzt+2ggMAdMg/AdZZ9T5UUxUjOUn+UU7ib
         m+NXuIInUhCckITIPgk+2UKrNQs2QlhROpmTnRxKehA2ZBG/Cc71Se9eH6SVkHa3zEVW
         f9S/lfGnpqxIGiOERPAJrOn/pVvpPyg8F/QCN/Hd3fqRS/UYrj2M09u3AJ6KueYRB21Q
         Fr5TQfT5Axnqb1umrJ38XYZpzw4v1OD5pxJrEbdNMAkTISOVPS3GjZFZ5zQUB7qxhBM7
         +Alm7tow53itcwzjtx3cVOghhKHbKgpwbf9g5YiHiHfPRA0Z+m35EIExKu5jmqlrhpdJ
         aDRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804601; x=1797409401; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
        b=zkGtxL/REtrhEvTwm3NfdBJGbYLfnkvx6uLDMAyaftElguMP05AOo+ZxgZKSp5/Qtt
         igZvpgSO1dYWNH86VH/8G9q0qhPpvqr68DzR7lcbRZ6hUdk20NjQEOsosuQqq8wLPJ1f
         ILq7Q2rWj1wqu1gB8D8Lth7pm7dWWSyroDs7CdIJU3wyp1TL7c0dTyFfd4vkXUja6m+g
         I+wlnd9rVCJN9+0Ecd5ydnSdw7PXbTNktnELWy0S0rGicTfS9CWDbKAYFEVV+WYzxSHf
         kUJXVOvqeRl3VDeAvjatowg+sCUjsRILsJapq27FkFmp+gKq3b3n5pEFeZwrg7gtyqSu
         hixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804601; x=1797409401;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g/9RMDqDWX9+OMT6q61BrVx8oyCRs0tI3KhF5pYIVbo=;
        b=ExBcBeasLjIO9E//Uebb1tDIEwywUdP119w0NJwFAU8JMkQmUtszBKLLlFF+ZvaTKO
         Uge9yCqlPUxbxbcAkGwsINAhuLPWsO3AQfCC7TV2XAvqsjYPIo3gjQKEW8W5QXsCmrK3
         vIzLl5N8V2l4CDBsLsH5XsOVgaUNp20VPTrk+MCWn2xt5EQcT4vkahpsLkRP4RReE34Y
         dH16PvV/aatLyiCvm1IuC0JbmzlkhDMfZ1urbUlG6vydQ+weWU65DpRF1y3LJ1D7XCvL
         a1kWl4sUJ+S8nRJdTAsD5ZCQtPWK5AqXoltsCR7HW6rqjPn0uwLp5vYq9sdlA8U01Gke
         2nLg==
X-Forwarded-Encrypted: i=1; AL+hErFXyAJe7no8w2hDkx6yQKGLQYb8jy6gl+RC1hAmbZFGLYhbFoOhTNrmlFnh58l/RK8xmu0CAhbe@vger.kernel.org
X-Gm-Message-State: AB4q+uHZPI98n/YDqPjw3sNJe+2GkKriNlP8bxzE1PRaabUhZQOccbBF
	oo/8teTzc7gu19QVLBeVKGx8J/V3wQGJUaioD97VsS+Swhx6cIluPkTvGh5UBtMgZQfYOJN0285
	hrCo6cWZmVtQjWcWguZdOlqUb9/GC/c05Bw==
X-Gm-Gg: AZFdTZcz/xB18r8QQEo7HPOrU++HuoIyLyRDMC0Cjkev6OTopPLXxUsS8stQqZkdG8H
	3RSUowUuKM+/j0+UoVGNcnpjU2+BydWCZnQ/VItO9BR8lTStwW77ICaL371psON6vAAZmNBt/Jt
	il8BvZSmfXnqQOrgXpc16PXqjQe3zgP4c+NfrSAFniM2AsQCSo6ryoHfjiehAkqekxQVjjV2ndc
	GnkMHSoTPVcIsXHwp1Qxkx4nzWr6wvyEOKZV2BxPeqBIyhKuP0aSD183M8Wjxw3dXfWrKZrJ5wq
	UVI3rB2rDyNvh1+HQxkeDlXqDZiEDY3r1Fo01iz7qKLnzNnYZR8up6yZ1EmgDXkYbBCNMijT0Gi
	XLx6qjsdU1wBkx/SE7RQc3IkTmFdynTtvVB3/
X-Received: by 2002:a05:6214:5c47:b0:921:8254:7a84 with SMTP id
 6a1803df08f44-923b49f4eebmr66080916d6.23.1796804601240; Wed, 09 Dec 2026
 00:23:21 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 08:23:20 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 03:21:55 -0500
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 00:19:23 -0800
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 03:19:14 -0500
In-Reply-To: <CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com>
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
 <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com> <179655145461.76477.1081548912221408111@gmail.com>
 <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
 <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com> <CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com>
From: Lian Wang <lianux.mm@gmail.com>
Date: Wed, 9 Dec 2026 08:23:20 +0000
X-Gm-Features: Aa3M54qVmbytX6ZZwlvbBgOju6TBQTZFtlJsoc3jeAovXdkxx_j1h3F-tdrMW-8
Message-ID: <CAD1ZK4a7gun4xBRWJxZzy+AenygODivfJ4kb8_=V6rpnr9bPBQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ben,

> That would give us a minimal base from which to collaborate, and then
> we can add:

Thanks for laying this out. The watermark check, cgroup allowlist and
PID-based OOM handler make sense to me as a starting point. We'd be
happy to help review and test all three as the next revision comes
together.

We'd also like to work with you on the follow-up patches. For victim
selection, we can use our mix of batch and latency-sensitive jobs to
try out policies based on memory use, oom_score_adj, age and NUMA
locality. We can also help implement and test batched kills to get back
above the watermark, a better estimate of free memory than NR_FREE_PAGES,
and a polling interval that adapts to memory pressure.

> 5. The constraint you mentioned about keeping the OOM within a selected cgroup
> 6. The test you offered

I'll start on these two this weekend, using your v4 series as the base.
I'll prototype the cgroup constraint and write a selftest that checks
the sibling's tasks survive if the selected batch task exits or moves
into that sibling before the OOM is handled. I'll share the code and
test results here so we can work through the details together.

Thanks,
Lian Wang
