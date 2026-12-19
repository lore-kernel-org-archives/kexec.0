Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2722606A338
	for <kexec@archiver.kernel.org>; Sat, 19 Dec 2026 10:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aPc75P3E;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XpukXFre
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NA5HHu18hPj39ZqHymi4OS1Wg4JBBsycSypdweCaKyU=; b=aPc75P3ErXUSxXnvq6MQV7NUi2
	vo2IhINbrl0s+uD7cd53RStIc8NyJ6qdVFr69kpmvsHyiTIFpj3otCPhm4THVgT7d1Zd2jbhKWqPM
	euJmDL6VeoTF6yedqjrPxndu3KhVy92oYe4RlR/fdEPKEw71Xon6kMaLetthZgyrBBs5+tKLJmaVV
	/0njVoiOJjUQ4tA6xCScKulSgzrBig3iQhWYtoa/yDIQsuOCdKAikuYVeUNT2fDhlf3YxiHhEOku1
	m1BRVfFBKBo2L8jO5QXzUDdelQaKZ0iJVm51HRlkk8+N/0+P0MwLMunWIuqj0wkJSM/lAr5EypY43
	umfL6NzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeruq-00000004c5y-24X4;
	Sat, 19 Dec 2026 10:43:52 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerui-00000004c3F-18Tq
	for kexec@lists.infradead.org;
	Sat, 19 Dec 2026 10:43:50 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=NA5HHu18hPj39ZqHymi4OS1Wg4JBBsycSypdweCaKyU=;
	b=XpukXFreXpYC6ArDVd0KG7qDm1ZaxtpoiJ33IHtcTJzFLHCp4MwXVeSSEXdeigMabp+ICXPFA
	dbCl8jd8XinSYV/+tz2dmnmW1l8aE/txA1+RHkRkmrg0KSNkN9rMdfhJlYpkb/ZfIhrEjsMFz8l
	pK11OAc0mXQ+BFZU0lTCICE=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4js1LH4HVlz1T4KL;
	Sat, 19 Dec 2026 18:42:15 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id CA1A9202E6;
	Sat, 19 Dec 2026 18:43:39 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 18:43:33 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v4 1/2] mm/memfd: reject seal additions while the mapping is frozen
Date: Sat, 19 Dec 2026 18:40:38 +0800
Message-ID: <20261219104039.40070-2-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219104039.40070-1-longwei27@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_024345_176286_762F135D 
X-CRM114-Status: GOOD (  18.41  )
X-Spam-Score: -4.4 (----)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A seal added to a memfd after the memfd was preserved with a
liveupdate session is accepted without any error, but the seal is
silently gone once the kexec handover is over: the retrieved memfd
no longer has it.

memfd_luo_preserve() snapshots the file seals into the serialized
state, but userspace may keep operating on the memfd until the
handover, so the preserve-time snapshot can diverge from the file:
seals can be added at any point in the window between preserve()
and kexec.  Operations that SHMEM_F_MAPPING_FROZEN already rejects
(ftruncate, fallocate, writes past the end of the file) cannot
diverge from the snapshot in the first place; the seal set is the
one preserved property with a change path still open.

Reject the change at the source instead of resampling the seals at
freeze time: memfd_add_seals() now fails with -EBUSY whenever the
shmem mapping is frozen, i.e. from preserve() until unpreserve(),
and after retrieve() until finish().  -EBUSY rather than -EPERM,
because the condition is temporary: it goes away once the live
update is cancelled or completes, or the session is finished.  The
permanent F_SEAL_SEAL rejection comes first, so adding seals to a
memfd that already has F_SEAL_SEAL keeps failing with -EPERM while
it is preserved.  Seals that are already present stay addable as a
no-op: the call only fails when it would add new seal bits,
consistent with memfd_add_seals()'s existing idempotency and with
shmem_setattr(), which also allows the same-size no-op truncate
while the mapping is frozen.

In-range content writes are unaffected: the folios are preserved
in place, so writes to them still carry over naturally.

Fixes: 8a552d68a86e ("mm: memfd_luo: preserve file seals")
Signed-off-by: Long Wei <longwei27@huawei.com>
---
 include/linux/shmem_fs.h |  6 ++++++
 mm/memfd.c               | 13 +++++++++++++
 mm/memfd_luo.c           |  5 +----
 3 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
index f89b4b151133..ecc319766a3c 100644
--- a/include/linux/shmem_fs.h
+++ b/include/linux/shmem_fs.h
@@ -208,6 +208,12 @@ static inline void shmem_freeze(struct inode *inode, bool freeze)
 		SHMEM_I(inode)->flags &= ~SHMEM_F_MAPPING_FROZEN;
 }
 
+/* Must be called with inode lock taken exclusive. */
+static inline bool shmem_is_mapping_frozen(struct inode *inode)
+{
+	return SHMEM_I(inode)->flags & SHMEM_F_MAPPING_FROZEN;
+}
+
 /*
  * If fallocate(FALLOC_FL_KEEP_SIZE) has been used, there may be pages
  * beyond i_size's notion of EOF, which fallocate has committed to reserving:
diff --git a/mm/memfd.c b/mm/memfd.c
index 05088ab210ba..3b5a33afa290 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -229,6 +229,14 @@ static unsigned int *memfd_file_seals_ptr(struct file *file)
 	return NULL;
 }
 
+static bool memfd_file_is_frozen(struct file *file)
+{
+	if (!shmem_file(file))
+		return false;
+
+	return shmem_is_mapping_frozen(file_inode(file));
+}
+
 #define F_ALL_SEALS (F_SEAL_SEAL | \
 		     F_SEAL_EXEC | \
 		     F_SEAL_SHRINK | \
@@ -292,6 +300,11 @@ int memfd_add_seals(struct file *file, unsigned int seals)
 		goto unlock;
 	}
 
+	if ((seals & ~(*file_seals)) && memfd_file_is_frozen(file)) {
+		error = -EBUSY;
+		goto unlock;
+	}
+
 	/*
 	 * SEAL_EXEC implies SEAL_WRITE, making W^X from the start.
 	 */
diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..277582211aab 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -63,10 +63,7 @@
  * ``ftruncate()`` and writes past the end of the file fail. ``fallocate()``
  * fails in all modes.
  *
- * Adding ``F_SEAL_WRITE`` also fails with ``-EBUSY`` while the memfd is
- * preserved, and after it is retrieved until the session is finished.
- * memfd_luo holds an extra reference on the memfd's folios, which the seal
- * treats as outstanding pins.
+ * Adding seals also fails with ``-EBUSY`` during that interval.
  *
  * Non-Preserved Properties
  * ========================
-- 
2.43.0


