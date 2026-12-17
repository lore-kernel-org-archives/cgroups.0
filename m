Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493473;
	b=wIfmWPR7wZNeVP9B+SJPyhazC//Vv+seh31x7qDqL37LBMvRtdQJa/D7HPhTp9CewgOS
	 LnSvL/6w7retIx3KH3T/2AHqXLdd1Fvx0aG+U3JBijH4bB9XZVrOEi63fif4TYgRotC7Z
	 hxjlf7pvG6f2E34Xt1Hnpcn14B507WjGeoP51RS8Jf36umOAaueH2P/vPJSbj33buDcPn
	 Ngf0b8u183y3Szgg3jSdQP7BrB6uxlaH+jPZTi12Uih/8F+pSxoVWbGgmeW+XVVH6tl/v
	 L1dytdH+dIjjwUZLCKUtPds+3t9qjL7a3lZl4o0BuIXyWBhebD/aW9h1ppVM3F2VNMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493473;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=gmcWF2u4oEFsZN04TfDcTyyOJkNcJ/ep42V9hz9Q4zs=;
	b=nnfz4qwPVQ5nSoHK2gXJ+BbdKZT1vVlUAiwY9pcBlBlXsKtDqsNUxrhELJ1OSCZOP0Og
	 ky2j25JXHeBob2W8MMtgVZ1cwIdVC5BjhESNbuGea1WM6zhbwIdxSMTUkwnuR6lTQfYaE
	 me6IacZShR66m5Kxar6iT8aTTKo0H+IkU6iE09Z4STk+LK7Ezp3Ymg+GIjndE+dVa7ILS
	 jiWgqfMzOll8odPuz1+0krvBAw6K/pTY+mdTz6zbuYy4n4eJVukyWsrR1zQie7yfeHvTb
	 07IRBI1oEBEs3QWRkV5KJctVcuJlg1nO3WpT+1Tg/bPP7gBcG3141qMyTpDktw8elew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcuO885i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1846C606A331;
	Thu, 17 Dec 2026 07:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcuO885i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6C71F01564;
	Thu, 17 Dec 2026 07:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493472;
	bh=gmcWF2u4oEFsZN04TfDcTyyOJkNcJ/ep42V9hz9Q4zs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ZcuO885icIzYkIK/Ben+zoYPUZJZoWnPCUJ+4kCQy/bQEQSLrfi1uDlnaZy1siQ/8
	 /n2NYrvpdmKShQ/ttCE3FpvT/OY+/Z5Ig9NQI/04I4nj2Wyt7DfEB9EfD2ErOCRd87
	 VXYFbSJS9sq+LTONF695wbHTjxlSSkFAUAb1AklBT4+ufExqT/gTY8WTQYz1jOFlgc
	 Ti5gHGY27+I4cMxrq7qK51ZpQOrHU2iD0Tjt6aGTdo2H37HhijAZMfjw5Q78kTMUo+
	 MNzeZdVYfiTC1swgaoCNv/u6Ht/ighL/yYoDvBVx8TRDakj0Xd2cmeGzT6tIadAJV3
	 bS64OTZlo/8iA==
Content-Type: multipart/mixed; boundary="===============0325840639060312228=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <a23daa8fb9733b8c89269ca5d25b2abf3a8381303d46f806cc833ab427f0b68f@mail.kernel.org>
In-Reply-To: <4f6c05ba14665ee6acb542aae7e3c4a395ac0434.1797488932.git.zhuhui@kylinos.cn>
References: <4f6c05ba14665ee6acb542aae7e3c4a395ac0434.1797488932.git.zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 1/6] memcg_ext: add cgroup-attached bpf_memcg_ops
From: bot+bpf-ci@kernel.org
To: hui.zhu@linux.dev,ast@kernel.org,daniel@iogearbox.net,john.fastabend@gmail.com,andrii@kernel.org,martin.lau@linux.dev,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,hannes@cmpxchg.org,mhocko@kernel.org,roman.gushchin@linux.dev,shakeel.butt@linux.dev,muchun.song@linux.dev,jp.kobryn@linux.dev,akpm@linux-foundation.org,shuah@kernel.org,davem@davemloft.net,kuba@kernel.org,hawk@kernel.org,sdf@fomichev.me,kpsingh@kernel.org,chen.dylane@linux.dev,yatsenko@meta.com,leon.hwang@linux.dev,a.s.protopopov@gmail.com,ameryhung@gmail.com,tklauser@distanz.ch,eyal.birger@gmail.com,rongtao@cestc.cn,haoluo@google.com,peterz@infradead.org,ojeda@kernel.org,nathan@kernel.org,kees@kernel.org,tj@kernel.org,jeffxu@chromium.org,mkoutny@suse.com,kernel@jfarr.cc,brauner@kernel.org,rdunlap@infradead.org,brgerst@gmail.com,masahiroy@kernel.org,willemb@google.com,kerneljasonxing@gmail.com,paul.chaignon@gmail.com,lance.yang@linux.dev,jiayuan.chen@linux.dev,emil@etsalap
 atis.com,ihor.solodrai@linux.dev,baohua@kernel.org,geliang@kernel.org,linux-kernel@vger.kernel.org,bpf@vger.kernel.org,cgroups@vger.kernel.org,linux-mm@kvack.org,netdev@vger.kernel.org,linux-kselftest@vger.kernel.org
Cc: laoar.shao@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 07:44:26 +0000 (UTC)

--===============0325840639060312228==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> memcg_ext: add cgroup-attached bpf_memcg_ops

TL;DR: Comment only: in bpf_memcg_get_func_proto(), "none of it sleeps" looks
inaccurate, since base helpers like copy_from_user may sleep. Charge-path
safety actually comes from rejecting sleepable programs. Suggests rewording.

> diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
> --- a/mm/bpf_memcontrol.c
> +++ b/mm/bpf_memcontrol.c

[ ... ]

> +static const struct bpf_func_proto *
> +bpf_memcg_get_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
> +{
> +	/*
> +	 * The base set is all a policy needs today, and none of it sleeps.
> +	 * Anything added here must be safe from the charge path.
> +	 */
> +	return bpf_base_func_proto(func_id, prog);
> +}

Is the comment "none of it sleeps" accurate?

For a CAP_PERFMON-capable loader, bpf_base_func_proto() returns
&bpf_copy_from_user_proto for BPF_FUNC_copy_from_user and
&bpf_copy_from_user_task_proto for BPF_FUNC_copy_from_user_task.  Both are
marked .might_sleep = true, and they are returned regardless of
prog->sleepable.

The charge path is actually protected by bpf_memcg_check_member() rejecting
sleepable programs, and by check_helper_call() rejecting might_sleep helpers
outside a sleepable context.  The proto table itself does not guarantee
anything.

Could the comment say that safety comes from rejecting sleepable programs
instead?  Otherwise someone relaxing bpf_memcg_check_member() for a new
member could believe the base helper set stays safe on the charge path.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49999737771
--===============0325840639060312228==--
