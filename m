Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001B5606A6AD
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 10:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kOoa+FLZ;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=I79ah+nY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1jFbdiN0VJHXDeW5Du0vAbTjUuJm/5W3GOOgMzsP0VA=; b=kOoa+FLZqscw+FmMLOEwV5MBVt
	LsCULrq3nU1BCknVPvZaXeSTmRR+B7F5+iH6rt3wNjHwddyS3r5RfohVh2mgN97JORtniLssLCUmy
	SbIuyLYqDAXC2HJZITI9E5dgO11mk+ZdeGW72ORBb+HjBGTx4bzVZKd46hAXFhh7pUZa9Ny8bpskm
	oCtXFRAl1Ni1IkMpbnCrys/nTaplt5LAdVfCMEFre0b/r1zK/lPI1Qe9gWEr+l0UupRyo5xJcM9Kx
	AT5uOqU9Fyd26yweo6N4Wwdz3kTblTOEEgZPx25iccJ8QDOmZwyyhY+CvfqMp3FDBN0SwDX1DzCqy
	ecPhjkGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxgT-00000000OUl-15b6;
	Fri, 11 Dec 2026 10:17:01 +0000
Received: from out28-147.mail.aliyun.com ([115.124.28.147])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxgQ-00000000OQx-3inr
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 10:17:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984210; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=1jFbdiN0VJHXDeW5Du0vAbTjUuJm/5W3GOOgMzsP0VA=;
	b=I79ah+nYi8T5CLBIRlfgYZjM9iWFDfgH8U2VGfa1otPX2cRCikaAJtJx09tHWX43K6lAGMxOD1g2YwGyPBNpcPYn5CNlo88QYvuz0GOfAXZn1t6oNbcKgVzLP/ig54nXjvNvwafN6Beg8Oh8HfvBH5kk3aDnKZaAO2hLJ4LJ6dA=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07655135|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.012581-0.00508193-0.982337;FP=16237790082615527135|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kLbD2RS_1796984209;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLbD2RS_1796984209 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:49 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: akpm@linux-foundation.org,
	bhe@redhat.com
Cc: guozh23@xiaopeng.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	stable@vger.kernel.org,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] fs/proc/vmcore: refresh elfcorebuf pointers after realloc
Date: Fri, 11 Dec 2026 18:16:49 +0800
Message-ID: <20261211101649.1859747-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_021659_257254_037B1DC7 
X-CRM114-Status: GOOD (  10.77  )
X-Spam-Score: 0.4 (/)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires a kdump second kernel with device RAM ranges; not exercised at runtime.
diff --git a/fs/proc/vmcore.c b/fs/proc/vmcore.c
index 1fe70c4ecc54..68638f533f46 100644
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
2.50.1


