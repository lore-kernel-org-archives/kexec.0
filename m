Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AAB606A687
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vRvEkZhV;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=q0zowJ8r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9UTmzOp/1A1QjmYpbQJD22WlHFwoQ9aS6vePG2QY7bQ=; b=vRvEkZhVNCkvyA
	J+ocUEIGtyQsck3dRHs9IhRS6PaoW9dNRyJPXKJqIKH+rbs0NQEEzHLLmrZelJeYHZORN+E/yQ1zu
	Wvn7+vFGekzjVzTQwmx7+688BJrCQUZqTE3DNCMKnNQrJwx+8uVF1k5Fw4FQQoJ0a6WMSfuTWsGX3
	IY81n6Lkt/cgqyF5Z73+qSdr13hf/xebVAK6x3mhuHGYXQk7/uDcsxd7DERXlafABEEMJ/bZHHYIi
	b/6APDfaRGtpsRl0IXQLdAjElVPyMwywqZIvLBp7Wf6JLN/7Z2Klqw5cKhP345qy31LlmakgHzCpZ
	FUlM2+rCOhN957FMqP6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1KZ-00000006ewn-344T;
	Mon, 14 Dec 2026 08:22:47 +0000
Received: from out28-53.mail.aliyun.com ([115.124.28.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1KV-00000006euL-40ei
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 08:22:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236557; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=9UTmzOp/1A1QjmYpbQJD22WlHFwoQ9aS6vePG2QY7bQ=;
	b=q0zowJ8rOBdch0G+HOMkssFlfHIP5y4g8Ck5ZGqAVwS+08P0Nhil2et4EYtLOLWOQnaRDzzjPvl4W5mAK3rcGrV31ZtwmFOMZB3tUxI7P6UgRExyI14d1t2N4h1TGT7VfDwqvdmx/7I7izIH/KVx70MQfeONSoF/c5osdOa2/dY=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07440437|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0117834-0.00409601-0.984121;FP=16814250834382079583|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kNQmeE6_1797236556;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNQmeE6_1797236556 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:36 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] fs/proc/vmcore: refresh elfcorebuf pointers after realloc
Date: Mon, 14 Dec 2026 16:22:36 +0800
Message-ID: <20261214082236.52823-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101649.1859747-1-zhugl3@xiaopeng.com>
References: <20261211101649.1859747-1-zhugl3@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002244_135622_BC01D7A7 
X-CRM114-Status: GOOD (  13.39  )
X-Spam-Score: -2.1 (--)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Liu Chao <liuc63@xiaopeng.com>

vmcore_add_device_ram_elf64() caches the ELF header and the first program
header in local variables before resizing the buffer.
vmcore_realloc_elfcore_buffer_elf64() may then free the old buffer and
allocate a new one, which happens whenever the rounded up size crosses a
page order boundary. Both cached pointers still refer to the freed buffer
and are dereferenced afterwards: e_phnum is read from the header to locate
the new entries and the program header pointer is written with the PT_LOAD
data of every device RAM range, so the new entries end up in freed memory.

Recompute both pointers from the current elfcorebuf once the reallocation
succeeded. The header contents are copied over by the reallocation, so
e_phnum is still valid, and the new size was calculated while the old
buffer was still alive.

Fixes: 7ad4d1f6e6ef ("fs/proc/vmcore: introduce PROC_VMCORE_DEVICE_RAM to detect device RAM ranges in 2nd kernel")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 fs/proc/vmcore.c | 3 +++
 1 file changed, 3 insertions(+)

Resent to the addresses listed in the current MAINTAINERS entry, as
the previous copy sent to bhe@redhat.com was not delivered.  No change to
the code.

Compiled in an x86-64 allmodconfig build (zero warnings).  Requires a kdump kernel with device RAM ranges; not exercised at runtime.

diff --git a/fs/proc/vmcore.c b/fs/proc/vmcore.c
index 1fe70c4ec..68638f533 100644
--- a/fs/proc/vmcore.c
+++ b/fs/proc/vmcore.c
@@ -1623,6 +1623,9 @@ static int vmcore_add_device_ram_elf64(struct list_head *list, size_t count)
 	/* Modify our used elfcore buffer size to cover the new entries. */
 	elfcorebuf_sz = new_size;
 
+	ehdr = (void *)elfcorebuf;
+	phdr_start = (void *)(elfcorebuf + sizeof(*ehdr));
+
 	/* Fill the added PT_LOAD entries. */
 	phdr = phdr_start + ehdr->e_phnum;
 	list_for_each_entry(cur, list, list) {
-- 
2.43.0


