Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257FE606A31F
	for <kexec@archiver.kernel.org>; Mon, 28 Dec 2026 03:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pa7m2BgR;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=epFJJE1F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:Message-ID:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bbFGYW2seIkoaWMDxd6YrNL8rNUTRbJ8aDgk0nhijc8=; b=Pa7m2BgRFq8X1DC/uDQypXmtpm
	UheM464eiQaOtol10ACwHDSuP1WzRbzbxtmet7Mlv93/Eo3M7aRKM7GjjSs44ibJ3eYuGIB6csfVw
	KDmr8rzIBW31PDraKKb43aBa5B1/5ai5YZH/xgZVyYlS5wEsGEYi2VjGdcXXyB1FnM+GW0ZZa9twz
	aMrdhlGuQkHGEUJSNlJoHmMxXc6fnDRDCN7Vow6cBV/MsbPgSrPpFUi58rBE5rMkaCm5Z4Opzxo+Y
	u75CR+BuB/k8GQ+MthnZfmJf5VLCdfZVouw1fyIsPnS3ROff9tpXn/logWA0o1h5d0tbTcBm/oQW/
	SDEN/rhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi150-00000001VCM-0GZx;
	Mon, 28 Dec 2026 03:07:22 +0000
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi14w-00000001VBz-2eob
	for kexec@lists.infradead.org;
	Mon, 28 Dec 2026 03:07:20 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jyLq14gvNz8Xrnt;
	Mon, 28 Dec 2026 11:07:09 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798427229;
	bh=aYs3Z1Tb/LyDKwdlqRD5A0agC1VIyMQrkJ2Taw9ddjs=;
	h=Date:From:To:Cc:Subject;
	b=epFJJE1F3ItjFuf4c1HUP2yUen+/WlSYOhpilsJ2SScYDN4jl9o3ZMTOlzLJi+Hvw
	 jrciqb45MfY7813rGAJk7XaZXvlJM/aBKvhpcgR6lkKSunIVLsxf5c7a1kAnJDKtSS
	 0tLW828/hM1ojMKAH4kXwziJTEbce/KH5NfwZqT1Myk3rQD1jHO8mabwFunHv1ICyk
	 62HKkaitBLP8sBObA7iGlRfmWYU9ik+WBDn37/3+fXChbQSx7rxCkXfmqqaI/noCAX
	 G1YFJ04tU1vndDM34gdX6S/afL2wA6EtleRYc8l03xITyztxyNsj/9n/pvpJf2kjp5
	 gYBJ7D1hJ4QeA==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BS371Yu056284;
	Mon, 28 Dec 2026 11:07:02 +0800 (+08)
	(envelope-from hu.shengming@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 28 Dec 2026 11:07:03 +0800 (CST)
X-Zmail-TransId: 2af96b31d257f25-9de1f
X-Mailer: Zmail v1.0
Message-ID: <20261228110703143uHLtvg_TVu2uXtd2UWyRA@zte.com.cn>
Date: Mon, 28 Dec 2026 11:07:03 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <hu.shengming@zte.com.cn>
To: <kexec@lists.infradead.org>
Cc: <kazuhito.hagio@nec.com>, <m-yamazaki2@nec.com>, <ltao@redhat.com>,
        <wang.haoyi@zte.com.cn>, <zhang.run@zte.com.cn>
Subject: =?UTF-8?B?W1BBVENIXSBGaXggaW50ZWdlciBvdmVyZmxvdyBvZiB0aGUgYml0bWFwIGZpbGUgb2Zmc2V0?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6BS371Yu056284
X-TLS: YES
X-ENVELOPE-SENDER: hu.shengming@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Mon, 28 Dec 2026 11:07:09 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B31D25D.000/4jyLq14gvNz8Xrnt
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_190719_243495_33E153E3 
X-CRM114-Status: GOOD (  13.84  )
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haoyi Wang <wang.haoyi@zte.com.cn>

set_bitmap_file() and sync_bitmap() compute the file offset of a bitmap
block as

    bitmap->offset + BUFSIZE_BITMAP * bitmap->no_block

BUFSIZE_BITMAP is 4096 and bitmap->no_block is an int, so the
multiplication is done in 32-bit signed int arithmetic.  It overflows
once the block number exceeds 524287, i.e. when max_mapnr is larger
than about 1.7e10 pages (a physical address space above 64 TiB, for
example a sparsely populated aarch64 machine with max_mapnr
0x500010000 and no_block 655362).

In set_bitmap_file() the overflowed old_offset no longer matches the
correct new_offset, which is computed from the 64-bit pfn, even when
both refer to the same block.  The function then writes the buffer at
the wrong offset and reads the old block back on top of the bits that
were just cleared, so clearing a bit of a high pfn is silently lost and
the bitmap on disk never changes.  sync_bitmap() writes the dirty block
at the overflowed offset as well.

The problem only shows up with a file-backed bitmap, that is with
--work-dir or when re-filtering an existing dump file: pages that
should be excluded stay in the output and the Dumpable pages count does
not change.  The cyclic in-memory bitmap path is not affected because
it does not use this arithmetic.

Cast BUFSIZE_BITMAP to off_t so that the multiplication is carried out
in 64-bit arithmetic in both places.

For no_block 655362 the old expression evaluates to -1610604544 while
the correct offset is 2684362752; with the cast both agree and
re-filtering a dump on the aarch64 machine above excludes the pages as
expected.

Fixes: 3a48f33dabb8c1cf637ee1c9d4e2623129cf76a0 ("[v1.2.6-03] Cleanup: make create_dump_bitmap() simple")
Signed-off-by: Haoyi Wang <wang.haoyi@zte.com.cn>
---
 makedumpfile.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/makedumpfile.c b/makedumpfile.c
index c017eca..ba45f4d 100644
--- a/makedumpfile.c
+++ b/makedumpfile.c
@@ -4780,7 +4780,7 @@ set_bitmap_file(struct dump_bitmap *bitmap, mdf_pfn_t pfn, int val)
 {
 	int byte, bit;
 	off_t old_offset, new_offset;
-	old_offset = bitmap->offset + BUFSIZE_BITMAP * bitmap->no_block;
+	old_offset = bitmap->offset + (off_t)BUFSIZE_BITMAP * bitmap->no_block;
 	new_offset = bitmap->offset + BUFSIZE_BITMAP * (pfn / PFN_BUFBITMAP);

 	if (0 <= bitmap->no_block && old_offset != new_offset) {
@@ -4865,7 +4865,7 @@ int
 sync_bitmap(struct dump_bitmap *bitmap)
 {
 	off_t offset;
-	offset = bitmap->offset + BUFSIZE_BITMAP * bitmap->no_block;
+	offset = bitmap->offset + (off_t)BUFSIZE_BITMAP * bitmap->no_block;

 	/*
 	 * The bitmap doesn't have the fd, it's a on-memory bitmap.
-- 
2.43.5

