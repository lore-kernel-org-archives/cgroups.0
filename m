Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434214;
	b=2kFnqgAblJ+YAPwZipn5nC207yq9eUQHNMPZOXCbMml26wagrU1+zoyxekRN+ovOGudl
	 FiRgVPY3L8cOeCqAjE+gYEbVvMvdPX1IK409KVnz1qpSSUWDklzX0iJBb+0NQ9nzpwxWS
	 SlHH7cPG42W53TtgvJ/m/Z6wcBWgEdPoqEI/1xWlA7L3fBbvU2sqSRzZjfpVmCouX8v9X
	 y2OuokRWfDd3nPg23DxaNLSlILP4rhzF+inErU6j6Mtg2kz2g5o72n75RahAlxQo4fnPz
	 1jJiHQxXc3morRZW4H8EfE+Ge26vyRCooUCaDXZAWOaWpvpcT7lyudBKvpQNxrekVbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434214;
	h=DMARC-Filter:DKIM-Signature:Cc:Message-Id:Mime-Version:
	 Content-Transfer-Encoding:From:X-Lms-Return-Path:Date:References:
	 X-Mailer:To:Subject:X-Original-From:In-Reply-To:Content-Type;
	bh=c5SgdfkgRVCTpd6RWir9iwJq0nwfg2GnAyvbrM35qcI=;
	b=iETd3JHXFOTmp6VdQ0qF/RFYtUkbSiP9pQthjdHv11Na94nDBuWhvWQvJgUyb7XrNNdg
	 j9dwlCJFprrzax5QMtBo9K1W9g7S/qBTSWhVvD32mxL6ujnvcOPHZMOPr8FXO9BQA1YAO
	 +16SAKRVYS9Xgnc0JaHT2BIpSViTeUM3eQBisK4RpyS7RkGrGPx22iqQ4ZDuA6rVNT37F
	 GNTLcjpF9iexBhg+rbUc9MORKKl7vMB6h3cT+ouFX97l2oBXYT4s4XsAnutP/d7+uXfEL
	 EWJhJVlCVUXVgH4csP5yp/GfFe7wRbqjYipcfRTMQ4lwc+bbnFrvQhsYTelIvGRIDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=I7EMzSOX;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8681606A322
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 15:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8681606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=I7EMzSOX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797434209; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=c5SgdfkgRVCTpd6RWir9iwJq0nwfg2GnAyvbrM35qcI=;
 b=I7EMzSOXj83pkk5lCg1xu8xZcJ1HTPhziWXYnm2Uj18aynkPZvKF4wpwhmLSsV3sh/wNY1
 XBhnwcrhVViV8fMhtRaoM8glwfbmqTdIe+Fj7MBCNY30VKy6n/Q5EmjkcuD7Kw9OQFALU3
 Lo9PyZNknhMcqgy1lCM4lrB/p8fcwhQ+droHYTrja+pwAS2D82lWKttey+0YytsLX4kFPo
 5Wv7Ar6BwELRvaL3W1P6AlCUB7uzCT9lk3CHtt3fVxbZW9FcXIhXSa8vWDJydD6iPG+VjX
 1/aHwSTCpfOyMJe3ZDI4gdFkwpamSqdmtxOIEEfm5liMQxun1SXWH1TycS+DAw==
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>, 
	<eddyz87@gmail.com>, <memxor@gmail.com>, <cgroups@vger.kernel.org>, 
	<bpf@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
Message-Id: <16dfcd1d5d98230006eb0b6efcfd3b536ece6eea.1797406441.git.zhouchuyi@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b22ab5f+5e8a30+vger.kernel.org+zhouchuyi@bytedance.com>
Date: Wed, 16 Dec 2026 23:15:14 +0800
References: <cover.1797406441.git.zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Subject: [RFC PATCH 5/6] bpf: Track trampoline lifetime with a static key for built-in hooks
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
In-Reply-To: <cover.1797406441.git.zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8

BPF programs attached to a built-in hook can rely on the caller to
serialize invocations. For example, programs attached to
bpf_rstat_flush() can update a shared parent counter without atomic
operations.

Taking a shared lock to call an empty hook can limit scalability.
If the caller checked for attached programs and skipped only the
lock, a program could attach after the check and run without
serialization.

Let a built-in hook declare a static key so callers can skip both
the lock and the call when the key is disabled. Look up the static
key by the hook's vmlinux BTF function ID. Match the full trampoline
key to distinguish functions with the same type ID in a module or a
BPF program.

Take a static key reference before publishing a new trampoline and
drop it after removing the trampoline from both hash tables. Update
the static key outside trampoline_mutex to keep text patching out of
the critical section. Drop the temporary reference on a lookup hit
or allocation failure. Reference counting allows the last put to race
with creation of another trampoline for the same target.

An enabled key does not imply that a program is attached. Loading a
single-target tracing program can acquire a trampoline before
attachment. Multi-attach programs acquire their trampolines when
the link is created. An old trampoline image can hold a reference
after detachment.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 include/asm-generic/vmlinux.lds.h |  1 +
 include/linux/bpf.h               | 29 +++++++++++++++++++++
 kernel/bpf/trampoline.c           | 42 +++++++++++++++++++++++++++++++
 3 files changed, 72 insertions(+)

diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 3eb732942d69..836659695e52 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -483,6 +483,7 @@
 		SCHED_DATA						\
 		RO_AFTER_INIT_DATA	/* Read only after init */	\
 		. = ALIGN(8);						\
+		BOUNDED_SECTION(__bpf_tramp_keys)			\
 		BOUNDED_SECTION_BY(__tracepoints_ptrs, ___tracepoints_ptrs) \
 		*(__tracepoints_strings)/* Tracepoints: strings */	\
 	}								\
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index ff0436781293..aa60fe328d3e 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1469,6 +1469,35 @@ static inline void bpf_tramp_image_add_skip(struct bpf_tramp_image *im, struct b
 	skip->target = target;
 }
 
+/*
+ * A built-in hook may skip the call when it has no BPF trampoline.
+ * Loading a program can enable the call before the first attachment,
+ * and references to old images can keep it enabled after detach.
+ */
+#if defined(CONFIG_BPF_JIT) && defined(CONFIG_DEBUG_INFO_BTF)
+struct bpf_trampoline_key {
+	const u32 *btf_id;
+	struct static_key_false *key;
+};
+
+extern const struct bpf_trampoline_key __start__bpf_tramp_keys[];
+extern const struct bpf_trampoline_key __stop__bpf_tramp_keys[];
+
+#define DEFINE_BPF_TRAMPOLINE_KEY(name)					\
+	BTF_ID_LIST_SINGLE(__tramp_id_##name, func, name)		\
+	static DEFINE_STATIC_KEY_FALSE(__tramp_key_##name);		\
+	static const struct bpf_trampoline_key __tramp_##name		\
+	__used __aligned(sizeof(void *)) __section("__bpf_tramp_keys") = { \
+		.btf_id = __tramp_id_##name,				\
+		.key = &__tramp_key_##name,				\
+	}
+
+#define bpf_trampoline_enabled(name) static_branch_unlikely(&__tramp_key_##name)
+#else
+#define DEFINE_BPF_TRAMPOLINE_KEY(...)
+#define bpf_trampoline_enabled(...) false
+#endif
+
 struct bpf_trampoline {
 	/* hlist for trampoline_key_table */
 	struct hlist_node hlist_key;
diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
index 21d460866dfe..013c0b24d1bc 100644
--- a/kernel/bpf/trampoline.c
+++ b/kernel/bpf/trampoline.c
@@ -370,12 +370,41 @@ static int direct_ops_mod(struct bpf_trampoline *tr, void *ptr, bool lock_direct
 }
 #endif /* CONFIG_DYNAMIC_FTRACE_WITH_DIRECT_CALLS */
 
+static struct static_key_false *bpf_trampoline_find_key(u64 key)
+{
+#ifdef CONFIG_DEBUG_INFO_BTF
+	const struct bpf_trampoline_key *entry;
+	struct btf *btf;
+	u32 id;
+
+	bpf_trampoline_unpack_key(key, NULL, &id);
+	for (entry = __start__bpf_tramp_keys; entry < __stop__bpf_tramp_keys; entry++) {
+		if (id != *entry->btf_id)
+			continue;
+
+		/* A module or a BPF program can have the same type ID. */
+		btf = bpf_get_btf_vmlinux();
+		if (!IS_ERR_OR_NULL(btf) && key == bpf_trampoline_compute_key(NULL, btf, id))
+			return entry->key;
+	}
+#endif
+	return NULL;
+}
+
 static struct bpf_trampoline *bpf_trampoline_lookup(u64 key, unsigned long ip)
 {
+	struct static_key_false *branch = bpf_trampoline_find_key(key);
 	struct bpf_trampoline *tr;
 	struct hlist_head *head;
 	int i;
 
+	/*
+	 * Patch the call site outside trampoline_mutex. Only a new
+	 * trampoline keeps the reference until its final put.
+	 */
+	if (branch && !static_branch_inc(branch))
+		return NULL;
+
 	mutex_lock(&trampoline_mutex);
 	head = &trampoline_key_table[hash_64(key, TRAMPOLINE_HASH_BITS)];
 	hlist_for_each_entry(tr, head, hlist_key) {
@@ -393,6 +422,7 @@ static struct bpf_trampoline *bpf_trampoline_lookup(u64 key, unsigned long ip)
 		goto out;
 	}
 
+	branch = NULL;
 	tr->key = key;
 	tr->ip = ftrace_location(ip);
 	INIT_HLIST_NODE(&tr->hlist_key);
@@ -406,6 +436,8 @@ static struct bpf_trampoline *bpf_trampoline_lookup(u64 key, unsigned long ip)
 		INIT_HLIST_HEAD(&tr->progs_hlist[i]);
 out:
 	mutex_unlock(&trampoline_mutex);
+	if (branch)
+		static_branch_dec(branch);
 	return tr;
 }
 
@@ -1287,6 +1319,8 @@ struct bpf_trampoline *bpf_trampoline_get(u64 key,
 
 void bpf_trampoline_put(struct bpf_trampoline *tr)
 {
+	struct static_key_false *branch;
+	u64 key;
 	int i;
 
 	if (!tr)
@@ -1305,8 +1339,16 @@ void bpf_trampoline_put(struct bpf_trampoline *tr)
 	 */
 	hlist_del(&tr->hlist_key);
 	hlist_del(&tr->hlist_ip);
+	key = tr->key;
 	direct_ops_free(tr);
 	kfree(tr);
+	mutex_unlock(&trampoline_mutex);
+
+	/* Another trampoline for the same target may already exist. */
+	branch = bpf_trampoline_find_key(key);
+	if (branch)
+		static_branch_dec(branch);
+	return;
 out:
 	mutex_unlock(&trampoline_mutex);
 }
-- 
2.20.1
