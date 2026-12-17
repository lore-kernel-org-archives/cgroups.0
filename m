Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511790;
	b=R2YjinLH2cP20ihNqfEAzVu3AU6zk5oS39mypJB71I0s/dkeuM2b5aZzPvmHYuZqoflv
	 S/vpQW5FPj3GeIgHHCUmEQM/eCgdkod0XTaHMTVzdc6kFbK5xOkdlSza3ybwuZEWPLG0j
	 8EdrWTyonBDNvO0gL4w+mgttTJm9dYQH/drJ2C6ymhuLs4/Kks1ZIc2llCB6hjnmLTbHa
	 T23QjlWTs2Jr7uLMh7XFnlYQ8O9IBAHWmT1MTyg5yURFd171vN/Q9UjIGP7Xwpoxuzki9
	 EHVk/eSeDWRMofGLnq0o6VjHLakENyTvkKRTkrKAzghWyQXSE7ZC9Kg88sedkomsfwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511790;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YbcIA9M64L33eay6rO/6psvcxwvYjUxfBkTmnYPHkMs=;
	b=UHgiOT3kFbTx3Jg+1el3BBpgdNnQEmtdP2gHiJ8JxlI9qQwSplrE2ZFT5jkzY4fyq/zd
	 nFZ/TFmMAq8d2U57YfHwenstGTzC+dgEeoB7jXSHs7a1KdJLdrXS8Pi0/KXoKKe7qxIfH
	 PUPIq1f6Xd6obmMDpClLUgaO/WZQvctTYRdoeH2p0zLG4Kjb749lfvBNk/5Vk0fOYV9+V
	 kn6oR+S/RCUUR7g1igsymQZUpXPggGDIBsH6lwAe33QCYFK1YNdzR1LLylq3aGRIgYkDC
	 ZJrDU6NagVFhHX6aHOF4RbBUZ/cqSNDyYWj7Zbi3eSBuLKKSgmSfWX6VQ4ltUkXC8pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IQp1Ddsi;
	arc=none smtp.remote-ip=95.215.58.16
Received: from mta1.migadu.com (out-16.mta1.migadu.com [95.215.58.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611C6606A329
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 12:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611C6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IQp1Ddsi
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=05sspAiKWAVbUBDVeTEcYhfFRKk9TTpGg5JPxheaBkA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797511787; v=1; x=1798116587;
 b=IQp1DdsilgpEoDeFBkBrlvNfWWA9KEQ8QROZtcqcIS7bqPEGN9fjnY4DdfirG61wqTxBV66c
 vEOCp/d5tRe2i2DaAGU+8X9fMK5ZWF1Vq8Jo+UIzLpDE6Nrdk3rx/pwhtMteW5AZI4UAL8PwVx+
 PUN3yYx+J4jIkF4ZpvrNtBVE=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id de2ebe9df229b485;
	Thu, 17 Dec 2026 12:49:47 +0000
X-Mizu-Trace-ID: de2ebe9df229b485
X-Migadu-Flow: FLOW_OUT
Message-ID: <eac9f1eb-421c-4aa8-99d7-51a065fd31b6@linux.dev>
Date: Thu, 17 Dec 2026 20:49:37 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/13] cgroup: Rename the task walking seq_file handlers
 to cgroup_threads_*()
To: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>,
 Zhan Xusheng <zhanxusheng1024@gmail.com>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-8-tj@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261215205342.1042564-8-tj@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/2026 4:53 AM, Tejun Heo wrote:
> cgroup.procs and cgroup.threads share the seq_file handlers which walk
> tasks, and they are named after cgroup.procs. Rename them to
> cgroup_threads_*() to prepare for cgroup.procs getting handlers of its own.
> No functional change.
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> ---
>   kernel/cgroup/cgroup.c | 28 +++++++++++++---------------
>   1 file changed, 13 insertions(+), 15 deletions(-)
> 
> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index d5618f6c5552..a6816c01550c 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -5635,7 +5635,7 @@ void css_task_iter_end(struct css_task_iter *it)
>   		put_task_struct(it->cur_task);
>   }
>   
> -static void cgroup_procs_release(struct kernfs_open_file *of)
> +static void cgroup_threads_release(struct kernfs_open_file *of)
>   {
>   	struct cgroup_file_ctx *ctx = of->priv;
>   
> @@ -5643,7 +5643,7 @@ static void cgroup_procs_release(struct kernfs_open_file *of)
>   		css_task_iter_end(&ctx->procs.iter);
>   }
>   
> -static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
> +static void *cgroup_threads_next(struct seq_file *s, void *v, loff_t *pos)
>   {
>   	struct kernfs_open_file *of = s->private;
>   	struct cgroup_file_ctx *ctx = of->priv;
> @@ -5654,8 +5654,7 @@ static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
>   	return css_task_iter_next(&ctx->procs.iter);
>   }
>   
> -static void *__cgroup_procs_start(struct seq_file *s, loff_t *pos,
> -				  unsigned int iter_flags)
> +static void *__cgroup_threads_start(struct seq_file *s, loff_t *pos, unsigned int iter_flags)
>   {
>   	struct kernfs_open_file *of = s->private;
>   	struct cgroup *cgrp = seq_css(s)->cgroup;
> @@ -5677,7 +5676,7 @@ static void *__cgroup_procs_start(struct seq_file *s, loff_t *pos,
>   	} else
>   		return it->cur_task;
>   
> -	return cgroup_procs_next(s, NULL, NULL);
> +	return cgroup_threads_next(s, NULL, NULL);
>   }
>   
>   static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
> @@ -5693,11 +5692,10 @@ static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
>   	if (cgroup_is_threaded(cgrp))
>   		return ERR_PTR(-EOPNOTSUPP);
>   
> -	return __cgroup_procs_start(s, pos, CSS_TASK_ITER_PROCS |
> -					    CSS_TASK_ITER_THREADED);
> +	return __cgroup_threads_start(s, pos, CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED);
>   }
>   
> -static int cgroup_procs_show(struct seq_file *s, void *v)
> +static int cgroup_threads_show(struct seq_file *s, void *v)
>   {
>   	seq_printf(s, "%d\n", task_pid_vnr(v));
>   	return 0;
> @@ -5824,7 +5822,7 @@ static ssize_t cgroup_procs_write(struct kernfs_open_file *of,
>   
>   static void *cgroup_threads_start(struct seq_file *s, loff_t *pos)
>   {
> -	return __cgroup_procs_start(s, pos, 0);
> +	return __cgroup_threads_start(s, pos, 0);
>   }
>   
>   static ssize_t cgroup_threads_write(struct kernfs_open_file *of,
> @@ -5845,19 +5843,19 @@ static struct cftype cgroup_base_files[] = {
>   		.name = "cgroup.procs",
>   		.flags = CFTYPE_NS_DELEGATABLE,
>   		.file_offset = offsetof(struct cgroup, procs_file),
> -		.release = cgroup_procs_release,
> +		.release = cgroup_threads_release,
>   		.seq_start = cgroup_procs_start,
> -		.seq_next = cgroup_procs_next,
> -		.seq_show = cgroup_procs_show,
> +		.seq_next = cgroup_threads_next,
> +		.seq_show = cgroup_threads_show,
>   		.write = cgroup_procs_write,
>   	},
>   	{
>   		.name = "cgroup.threads",
>   		.flags = CFTYPE_NS_DELEGATABLE,
> -		.release = cgroup_procs_release,
> +		.release = cgroup_threads_release,
>   		.seq_start = cgroup_threads_start,
> -		.seq_next = cgroup_procs_next,
> -		.seq_show = cgroup_procs_show,
> +		.seq_next = cgroup_threads_next,
> +		.seq_show = cgroup_threads_show,
>   		.write = cgroup_threads_write,
>   	},
>   	{

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Thanks.

-- 
Best regards
Ridong

