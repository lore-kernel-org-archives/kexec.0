Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D21C606A33C
	for <kexec@archiver.kernel.org>; Sat, 19 Dec 2026 10:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AW/H9HSR;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=GEmVUwii
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QAmEWW1zstPhyZUabWTzV90Agb5/DrFLyfymWOV/c/A=; b=AW/H9HSRTPs1RRh1e80FEQ4Nrg
	3JI4P7Omyd8pJrHXEoI4S0hAOJbFwGRPYd7TI/X3eTcNXOGn7uzOZqZl3Hu21MVomSjFH1uWA64Od
	NTPxLW9QDimwsOStCCgjUf/82YeXjpHq1Cto8az8hpe20C4qzLlJKa42QAo5gHB6oIB7KSwnFNQOb
	MGmqdsfCiUWoxuDZfuTZWuj/X2Ccr0DPiRMErFtvIV2t8IL8xu2a9CSCVTQPZD8A9wMcpOoujlJDx
	BBvbJEzY6ObTjmvMrsZgJz71dkfdHYCaHxNRXBJzcMOnhvC6RjRVcU2L4o/X6PligPX84FxlsGXPT
	yTUhxxOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeruq-00000004c5e-0muk;
	Sat, 19 Dec 2026 10:43:52 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerui-00000004c3E-18DY
	for kexec@lists.infradead.org;
	Sat, 19 Dec 2026 10:43:49 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QAmEWW1zstPhyZUabWTzV90Agb5/DrFLyfymWOV/c/A=;
	b=GEmVUwiigLh152ITRpuBZGTsmrc9Ob4abxL4PzjFo6LDsXfSDM13Lj9GbC8yzk7eM3S4IVCgV
	XuFr0WdHDYGYaDo8ZgxN97QZtdFjzY+1z56ObITmyYZ30hkbUZbVOaM/RF2bE9W7h9nJ++Uh+7j
	OpF//KqQ3jbZ3OCvSGwXHCI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4js1LH3Kbyz1T4GL;
	Sat, 19 Dec 2026 18:42:15 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id AB63A202E6;
	Sat, 19 Dec 2026 18:43:39 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 18:43:35 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v4 2/2] selftests/liveupdate: verify seals cannot be added while preserved
Date: Sat, 19 Dec 2026 18:40:39 +0800
Message-ID: <20261219104039.40070-3-longwei27@huawei.com>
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
X-CRM114-CacheID: sfid-20261219_024345_176861_A529E976 
X-CRM114-Status: GOOD (  11.98  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a non-kexec case to liveupdate.c.  While a memfd is preserved,
adding a new seal must fail with -EBUSY; re-adding a seal it
already has must succeed as a no-op; adding any seal to a memfd
that already has F_SEAL_SEAL must fail with -EPERM, which takes
precedence over the frozen state.  Sealing must work again after
the session is closed and the memfd unpreserved.

The test creates its own memfd with MFD_ALLOW_SEALING instead of
using the create_and_preserve_memfd() helper, which creates the
memfd without it and thus unsealable.

Signed-off-by: Long Wei <longwei27@huawei.com>
---
 .../testing/selftests/liveupdate/liveupdate.c | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..cbd05e04c023 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -359,6 +359,68 @@ TEST_F(liveupdate_device, prevent_double_preservation)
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
+	int session_fd, mem_fd, seal_fd, ret;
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
+	/* Seals that are already present stay addable as a no-op */
+	ASSERT_EQ(fcntl(mem_fd, F_ADD_SEALS, F_SEAL_SHRINK), 0);
+
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, mem_fd, 0x1234), 0);
+
+	/* Adding a new seal is not allowed while the memfd is preserved */
+	ret = fcntl(mem_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, -1);
+	EXPECT_EQ(errno, EBUSY);
+
+	/* Re-adding a seal the memfd already has is a no-op */
+	EXPECT_EQ(fcntl(mem_fd, F_ADD_SEALS, F_SEAL_SHRINK), 0);
+
+	/* Closing the session unpreserves the memfd */
+	ASSERT_EQ(close(session_fd), 0);
+
+	ret = fcntl(mem_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, 0);
+
+	ASSERT_EQ(close(mem_fd), 0);
+
+	/* F_SEAL_SEAL keeps failing with EPERM while preserved */
+	session_fd = luo_create_session(self->fd1, "no-seal-while-preserved-2");
+	ASSERT_GE(session_fd, 0);
+
+	seal_fd = memfd_create("test-seal-seal", MFD_ALLOW_SEALING);
+	ASSERT_GE(seal_fd, 0);
+
+	ASSERT_EQ(fcntl(seal_fd, F_ADD_SEALS, F_SEAL_SEAL), 0);
+
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, seal_fd, 0x5678), 0);
+
+	ret = fcntl(seal_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, -1);
+	EXPECT_EQ(errno, EPERM);
+
+	ASSERT_EQ(close(session_fd), 0);
+	ASSERT_EQ(close(seal_fd), 0);
+}
+
 /*
  * Test Case: Create Session with No Null Termination
  *
-- 
2.43.0


