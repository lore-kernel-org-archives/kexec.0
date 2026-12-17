Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB555606A680
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 11:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rMAy3JBe;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=e14KVurh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DZYNTmanBXFTXzegEmmv+oG5WzQJ9iVB/hiFpIb8v8Y=; b=rMAy3JBeIVCAsNY7N+AdUvf0jE
	h2uFsoqbOFTjbSoo04va+vk5vPW5cueIOFTHGTayboLDqNagD/8/tB5/cA0nGr68X7LtlfbBlAFK9
	DMzFSpLdnQZQKlTM/4MMhq/XZ4OKkytheiPWPi9PoiPnYsrAmcPkhBBNwY2s7wWBEo/c6j35i4UiW
	r83W936dmtQPFW+WLZyRMZyQc+2LNJAnm/4G5/uDG0SYKXzHu+iOuEQ5aIJhuSvM9+wf89WnXM9SE
	idGvRBukiIjw5QaYO4Rn6Rfn+LmKiI116R6BEDT4efS0KMWi+t0zJ+TmIodLcWmkxnNPe5cT6l6Es
	/kgTsNKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9rY-0000000Gcju-3Dmw;
	Thu, 17 Dec 2026 11:41:32 +0000
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9rS-0000000GcgF-1z51
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 11:41:32 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=DZYNTmanBXFTXzegEmmv+oG5WzQJ9iVB/hiFpIb8v8Y=;
	b=e14KVurh5aD5L7ZiMGKW0VpLaTUkUiJowjuE+TqUvPxHLloRWCWuaAj3FMU6/J/wdBW+wdVxq
	wRl5gQcuDL+SHZ6JI6xdoUsAy+LDvCwjLeIcz3/HJnshh+oABGanIqi4dUl+achBDJRepHPhtI9
	coaR1dwoatu7FvU/azBczu4=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jqpjb0MB6z1K9Wh;
	Thu, 17 Dec 2026 19:39:47 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 105964057A;
	Thu, 17 Dec 2026 19:41:20 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 19:41:19 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v3 2/2] selftests/liveupdate: verify seals cannot be added while preserved
Date: Thu, 17 Dec 2026 19:38:20 +0800
Message-ID: <20261217113820.220143-3-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217113820.220143-1-longwei27@huawei.com>
References: <20261217113820.220143-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_034127_002230_3784C0E9 
X-CRM114-Status: GOOD (  10.82  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a non-kexec case to liveupdate.c: while a memfd is preserved
F_ADD_SEALS must fail with -EBUSY, and sealing must work again
after the session is closed and the memfd unpreserved.

The test creates its own memfd with MFD_ALLOW_SEALING instead of
using the create_and_preserve_memfd() helper, which creates the
memfd without it and thus unsealable.

Signed-off-by: Long Wei <longwei27@huawei.com>
---
 .../testing/selftests/liveupdate/liveupdate.c | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..1f0c9eb9a8fd 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -359,6 +359,44 @@ TEST_F(liveupdate_device, prevent_double_preservation)
 	ASSERT_EQ(close(session_fd2), 0);
 }
 
+/*
+ * Test Case: Prevent Seal Addition While Preserved
+ *
+ * Verifies that seals cannot be added to a memfd while it is preserved with
+ * a liveupdate session: F_ADD_SEALS fails with EBUSY. Sealing must work
+ * again after the session is closed and the memfd is unpreserved.
+ */
+TEST_F(liveupdate_device, no_seal_while_preserved)
+{
+	int session_fd, mem_fd, ret;
+
+	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
+	if (self->fd1 < 0 && errno == ENOENT)
+		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
+	ASSERT_GE(self->fd1, 0);
+
+	session_fd = luo_create_session(self->fd1, "no-seal-while-preserved");
+	ASSERT_GE(session_fd, 0);
+
+	mem_fd = memfd_create("test-memfd", MFD_ALLOW_SEALING);
+	ASSERT_GE(mem_fd, 0);
+
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, mem_fd, 0x1234), 0);
+
+	/* Sealing is not allowed while the memfd is preserved */
+	ret = fcntl(mem_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, -1);
+	EXPECT_EQ(errno, EBUSY);
+
+	/* Closing the session unpreserves the memfd */
+	ASSERT_EQ(close(session_fd), 0);
+
+	ret = fcntl(mem_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, 0);
+
+	ASSERT_EQ(close(mem_fd), 0);
+}
+
 /*
  * Test Case: Create Session with No Null Termination
  *
-- 
2.43.0


