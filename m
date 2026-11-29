Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795930708;
	b=rJrulpb1raS1ZKMlun6rhSQ8FsNWT9toj9xRqlsNgMZAwA2RdJJRXWT0ASGso54+HEzQ
	 r63ZCHArMzgG7biULa8K7VYIMCsRmDC8WObWhgVgCW6EwsMgucPDi91P2oUAzUGPMd2/r
	 oqzrFyHveDbtww2CwczlWMDZheVkdnfP7cMuXNNhcU/0zQ4hQOvy8FFNkvrQ+5w3ITep7
	 Ah1PJUUBcStJ/MZWZX+29fP65rdslgqxIuRiwR5YEI1U25fP14oD79tkaZ6ixFWryErce
	 sw7R+zgp7zEJv7PCS4UUcNo4xceJ/KTW8PJJKNRmZtM5mc5OycihXlIpFCbELic7yMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Y0KbF1xkxFwII8M/DALrErGWYq1KTCLz+S/am5Yepts=;
	b=4NzEgSOQGIx9ya5B6/rG5KmYFd/3QaroOqFFoG4X1VsKLTlsTHGgjx5lUP4D+Qu9XJX+
	 +Ui7v3ex+Fk6mOszlabpMhdvLFTFRE/ngQ0nfKosv9f16oVWcCfNln6y/ahd1HJ+NuXzg
	 vzsOY/KKM/rlToA827PVJLOLU0PsfplIUNt0OV+yplgUNwqM9d2FTUylj7fbwLaInJnZO
	 GJCKjna+ip9RncgHI6iySDwsqW8oQQwLmhtXq+BKy876hJgC5GfLLhsFVK/2GpWYLd693
	 0OANon+67CnetNCuH2Mq6bV2VogiPE09ZptIGEFB9o+rhRH/JvnT8DWS+LZMFlzFORQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NYxqXnME;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEBD606A32E
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 05:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BEBD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NYxqXnME
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67dc7eb1442so10076672d50.0
        for <cgroups@vger.kernel.org>; Sat, 28 Nov 2026 21:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795930706; x=1796535506; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y0KbF1xkxFwII8M/DALrErGWYq1KTCLz+S/am5Yepts=;
        b=NYxqXnMEFCfcVeMnguFsQAgfNLHPyLRa+KLjkVmDRZeFngFjxgqKKwImKvWqOX59sA
         7yo5EHPtAH8mD5db823260jpxLqRYKVl+jrK7zQc4QSpbwPHIPvargT5BQ59eDiOnSwD
         nW2ICwkBYC97zXBdtKnqyI8Yany3EbRcPzrOU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930706; x=1796535506;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0KbF1xkxFwII8M/DALrErGWYq1KTCLz+S/am5Yepts=;
        b=yS+5fEing2grNpj0KLfqOpHqxZ3Mg8IwqcnNoUZyUwE4qyn7ntYPDWUgfb4s0SCEHl
         anF/sDrJEm36jWzWHq2CsgPfX2WDTiWYFtAYqMaa+LhAnse73FRb/8EaDei1UHf8dfEQ
         mmZSSGLiQoIbiMxhzBLgkRI5pNBPoGf5Zh6gOwZPe1w6zobL7Yln+zbIWwBoeE4gjIkz
         aEvUiKrPARIJDmV7mr8tFlG/lwCAw6zVL/ruqblIruNLydGcziCQEsyy5qOJ9KnSbVqm
         g9itOHVxD7+6Tm8gkgOV4x5dqc+ReO5NfCASYT2ipS4FE01AP+nFGfKedOmmO1yTe5g5
         0hhQ==
X-Forwarded-Encrypted: i=1; AL+hErEhoAgy6Kj6JU7FtS4aa2ZF4StCYcfh/HbCVBr/a7LSD8JJlcL+hmCpD2opcf5aKrWABuRk1dqc@vger.kernel.org
X-Gm-Message-State: APuU4Z/zbxlTGd2zescj3fSeg+TFNfe19cgci/3Z3Q9nwUnHgyu/HxKK
	Q3qxja8lDKwTKnqGvwP6dzJARwrS6MqlQdT11Uaa6e/Un0TNd97zKA2MjJM1dLWwvK0=
X-Gm-Gg: AZFdTZdGsNDfyia8exKe2kyrqHhkrgjhI5ra1yUuqBggKbUV8EJ7V78NolDy6EVWRtv
	ESbCXpckAUDILpqTsLSaer3z3sT5lbgK0azC1pkxut00ZQ+JBNHxQ96XAlQ1Fro1M110RNHODAi
	xg1p4zMlZFtk+d1nHBVWWu//3B1bh94VNgNy9HcDhA+6CrHXzRlYrtTRWUHM5Pds8lHjs7AoWq5
	PK52veEh8J2MrPsqcjzfTtC+WpJNvxm1rml8TmVqqtc7EwNROPvAFfzc1E0VegsEv0jVuRjl5Pc
	5A1ZT9fQ7eCHjiCcDBERZv5u7xTRhSsPfar2rVQioWxkf6eQI8nniGwx3w0SIDrth8Pod9mhX8f
	TpgIeiWBSHL47BOwMDOrXkUP+XZ/WiEhv74b3yzRN4QSvoUlz8JjjX6+MeOuTOUVH2wfkIL4Qjz
	rC0z2QP117aWGIt1umebsZtz55nU72MykBdOo6Bfd6lRT7ReaBclfv45+GMiUbfbP8yrrI//aPG
	yWTgCoYwgtKPB1x2xCKCHjkc5j+AnSQ3iqkQcWPN65QgqfGG4ToyiknIQeJVAUAkYMFdF0eh3o3
	BL/Gk+q8OsQxfS1tfzCqqY06HMRlmnLjMtouovZD1ChbVxETy1IvFd1BCg/LVxFrg5j6+OQqSlQ
	YDzpS3yHfim8ZRgKASzHowKzAiWQjaw4G/A5yi3NLWWaEQUtuiSVBZ0In2chJzLDFdw+WKGUCov
	q3itK0YVslTWSJQ9AFJaKDTRsmy/LpYsxAOeUxV6My/IDs8OsIS2GZoe/lACLRqE7r7IuMPQfAt
	TV2me22LCjQ4M9Wxge5L0VnX2xE3bMXWanOmZjvtTQ3
X-Received: by 2002:a05:690e:1488:b0:67d:a7cb:7a1d with SMTP id 956f58d0204a3-67df444c6camr13539916d50.64.1795930706390;
        Sat, 28 Nov 2026 21:38:26 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3378f59sm12904133d50.14.2026.11.28.21.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:38:24 -0800 (PST)
Date: Sat, 28 Nov 2026 21:38:22 -0800
Message-ID: <585ed83ddec44c113953c0c42bcae759b3074e9b.1795930577.git.chris@chrisdown.name>
In-Reply-To: <cover.1795930577.git.chris@chrisdown.name>
References: <cover.1795930577.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/3] kernfs: Build paths in linear time with respect to
 depth
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Serge Hallyn <serge.hallyn@ubuntu.com>,
    Ingo Molnar <mingo@redhat.com>,
    Peter Zijlstra <peterz@infradead.org>,
    Juri Lelli <juri.lelli@redhat.com>,
    Vincent Guittot <vincent.guittot@linaro.org>,
    Dietmar Eggemann <dietmar.eggemann@arm.com>,
    Steven Rostedt <rostedt@goodmis.org>,
    Ben Segall <bsegall@google.com>,
    Mel Gorman <mgorman@suse.de>,
    Valentin Schneider <vschneid@redhat.com>,
    K Prateek Nayak <kprateek.nayak@amd.com>,
    Yonghong Song <yonghong.song@linux.dev>,
    Alexei Starovoitov <ast@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    driver-core@lists.linux.dev,
    cgroups@vger.kernel.org,
    bpf@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

kernfs nodes only point to their parent. To build a path top-down,
kernfs_path_from_node_locked() walks back up from the leaf for each
name, so the work grows with the square of the depth. Reading
/proc/<pid>/cgroup does this with IRQs off and css_set_lock held, so a
read from a deep delegated subtree can hold up fork and exit elsewhere
on the machine, which is certainly suboptimal.

Nobody needs a hierarchy that deep, and it's up to whoever delegates a
subtree to set cgroup.max.depth on it. But cgroup.max.depth defaults to
max, so where that hasn't been done, anyone with a delegated subtree can
make one. As an example, take a 4 CPU VM where one task reads
/proc/self/cgroup in a loop from the bottom of a chain of cgroups. The
median time for a fork() and exit on another CPU is:

    depth of reader    before    after
    (no reader)        51us      52us
    64                 56us      53us
    256                363us     60us
    1024               5.0ms     93us
    2046               21.9ms    117us

The names are a single character, so at 2046 the path is just short of
PATH_MAX.

Let's fill the buffer from the end as we walk up instead, and move the
path to the front once it's complete.

This also changes what happens when the path doesn't fit: we now return
-E2BIG and leave the end of the path in the buffer. Reads of
/proc/<pid>/cgroup then fail with ENAMETOOLONG instead of getting the
first 4095 bytes, and reads of /proc/<pid>/mountinfo fail with ERANGE
once they reach a cgroup mount whose root is such a path. That's how
both behaved until commit ff6d413b0b59 ("kernfs: Convert
kernfs_path_from_node_locked() from strlcpy() to strscpy()"), which
changed these callers to check for -E2BIG but copied the names with
scnprintf(), so it was never returned. Callers which ignore the return
value, like the tracepoints, print the end of the path, which is the
more useful part.

We also now return -E2BIG for a zero length buffer instead of writing to
it, although no caller passes one.

In the same VM, the median time for a read of /proc/self/cgroup from the
bottom of the chain is:

    depth    before    after
    4        304ns     258ns
    16       549ns     396ns
    64       2.8us     1.0us
    256      69us      4.2us
    1024     2.5ms     20us
    2046     12.0ms    43us
    15000    3.3s      643us

At 15000 the path doesn't fit. Before this change it is truncated, and
after it the read fails.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/kernfs/dir.c        | 70 +++++++++++++++++++++++++++---------------
 include/linux/kernfs.h |  6 ++--
 2 files changed, 48 insertions(+), 28 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 800af10d9511..92270c9ac143 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -94,6 +94,21 @@ static struct kernfs_node *kernfs_common_ancestor(struct kernfs_node *a,
 	return a;
 }
 
+/*
+ * Put @str in front of the path which starts at @buf + *@pos. If it doesn't
+ * all fit, keep the end of it and return false.
+ */
+static bool kernfs_path_prepend(char *buf, size_t *pos, const char *str,
+				size_t len)
+{
+	size_t copy = min(len, *pos);
+
+	*pos -= copy;
+	memcpy(buf + *pos, str + len - copy, copy);
+
+	return copy == len;
+}
+
 /**
  * kernfs_path_from_node_locked - find a pseudo-absolute path to @kn_to,
  * where kn_from is treated as root of the path.
@@ -120,9 +135,9 @@ static struct kernfs_node *kernfs_common_ancestor(struct kernfs_node *a,
  *
  * [3] when @kn_to is %NULL result will be "(null)"
  *
- * Return: the length of the constructed path.  If the path would have been
- * greater than @buflen, @buf contains the truncated path with the trailing
- * '\0'.  On error, -errno is returned.
+ * Return: the length of the constructed path.  If the path doesn't fit in
+ * @buf, -E2BIG is returned and @buf contains as much of the end of the path
+ * as fits, with the trailing '\0'.  On other errors, -errno is returned.
  */
 static int kernfs_path_from_node_locked(struct kernfs_node *kn_to,
 					struct kernfs_node *kn_from,
@@ -130,9 +145,10 @@ static int kernfs_path_from_node_locked(struct kernfs_node *kn_to,
 {
 	struct kernfs_node *kn, *common;
 	const char parent_str[] = "/..";
-	size_t depth_from, depth_to, len = 0;
-	ssize_t copied;
-	int i, j;
+	size_t depth_from, pos, len, i;
+
+	if (!buflen)
+		return -E2BIG;
 
 	if (!kn_to)
 		return strscpy(buf, "(null)", buflen);
@@ -147,29 +163,33 @@ static int kernfs_path_from_node_locked(struct kernfs_node *kn_to,
 	if (WARN_ON(!common))
 		return -EINVAL;
 
-	depth_to = kernfs_depth(common, kn_to);
 	depth_from = kernfs_depth(common, kn_from);
 
-	buf[0] = '\0';
-
-	for (i = 0; i < depth_from; i++) {
-		copied = strscpy(buf + len, parent_str, buflen - len);
-		if (copied < 0)
-			return copied;
-		len += copied;
-	}
+	/*
+	 * We can only walk towards the root, so fill @buf from the end and
+	 * move the path to the front once it's complete. If the path is too
+	 * long, we stop and keep the end of it.
+	 */
+	pos = buflen - 1;
+	buf[pos] = '\0';
 
-	/* Calculate how many bytes we need for the rest */
-	for (i = depth_to - 1; i >= 0; i--) {
-		const char *name;
+	for (kn = kn_to; kn != common; kn = rcu_dereference(kn->__parent)) {
+		const char *name = rcu_dereference(kn->name);
 
-		for (kn = kn_to, j = 0; j < i; j++)
-			kn = rcu_dereference(kn->__parent);
+		if (!kernfs_path_prepend(buf, &pos, name, strlen(name)) ||
+		    !kernfs_path_prepend(buf, &pos, "/", 1))
+			return -E2BIG;
+	}
 
-		name = rcu_dereference(kn->name);
-		len += scnprintf(buf + len, buflen - len, "/%s", name);
+	for (i = 0; i < depth_from; i++) {
+		if (!kernfs_path_prepend(buf, &pos, parent_str,
+					 sizeof(parent_str) - 1))
+			return -E2BIG;
 	}
 
+	len = buflen - 1 - pos;
+	memmove(buf, buf + pos, len + 1);
+
 	return len;
 }
 
@@ -217,9 +237,9 @@ int kernfs_name(struct kernfs_node *kn, char *buf, size_t buflen)
  * path (which includes '..'s) as needed to reach from @from to @to is
  * returned.
  *
- * Return: the length of the constructed path.  If the path would have been
- * greater than @buflen, @buf contains the truncated path with the trailing
- * '\0'.  On error, -errno is returned.
+ * Return: the length of the constructed path.  If the path doesn't fit in
+ * @buf, -E2BIG is returned and @buf contains as much of the end of the path
+ * as fits, with the trailing '\0'.  On other errors, -errno is returned.
  */
 int kernfs_path_from_node(struct kernfs_node *to, struct kernfs_node *from,
 			  char *buf, size_t buflen)
diff --git a/include/linux/kernfs.h b/include/linux/kernfs.h
index 73786b567ccd..056a61edfd62 100644
--- a/include/linux/kernfs.h
+++ b/include/linux/kernfs.h
@@ -608,9 +608,9 @@ static inline void kernfs_init(void) { }
  *
  * If @kn is NULL result will be "(null)".
  *
- * Returns the length of the full path.  If the full length is equal to or
- * greater than @buflen, @buf contains the truncated path with the trailing
- * '\0'.  On error, -errno is returned.
+ * Return: the length of the constructed path.  If the path doesn't fit in
+ * @buf, -E2BIG is returned and @buf contains as much of the end of the path
+ * as fits, with the trailing '\0'.  On other errors, -errno is returned.
  */
 static inline int kernfs_path(struct kernfs_node *kn, char *buf, size_t buflen)
 {
-- 
2.56.1

