Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141CB606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 15:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZSHBUHAa;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eymNtFJU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bMvTqQrNwMhXwnEc1uTrXU9lVDrOhzMPalTC9QO2QeY=; b=ZSHBUHAa+IVK5p
	1aHus8R11qTgnSqJTl7VNfRt4Sumet8I3xcMpZ8s0/u91Nv/k+55ClQAUoUEzoaVrrW34PuiF4mjF
	lkPCcytdGV/c+pU4cKvxN567ofXhk888uXsCx5ANZvFc/98yMlWFhq9NwNOfrNLwgUXdGynzGcdVJ
	Mu5vj7PbufVoKA7U7SfLf92320b+eV+1dLpJ1zsjMrk8jzdF7nHUQAR5zBP1OpJKZ/0qp9ayzJBEW
	6ur3wj4V3iobNT1hjNjcda6n+wCGvxLBYKXGkj50CB2L9eXSEUydcxj5GmSH37SsNhDzJCVZVa+gn
	h+zPOT2mYtrIX97xRHoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJw4-0000000CVEk-2hfs;
	Wed, 09 Dec 2026 15:50:28 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJw1-0000000CVB4-1AFt
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 15:50:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831424;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bMvTqQrNwMhXwnEc1uTrXU9lVDrOhzMPalTC9QO2QeY=;
	b=eymNtFJU0Zm99QZoImpIJRGUJeUaJ24hidzNBvMY/uims5FLukJEQetQJvy7KoZW1DSdF3
	cE5AWtpqwyHTSsydqiiqvJs+RGE8xf3ndx+duHRVqetw7CsXbN3dZ5n0Uc6TPbGaYxWyiu
	Ofvp9/UI0msqbfjMvtdEo9uGdHEjrSA=
X-MC-Rep: binary re single
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-83-Jr55uonDNvOBOzB7--Wf_A-1; Wed, 9 Dec 2026 15:50:21 +0000
X-MC-Unique: Jr55uonDNvOBOzB7--Wf_A-1
X-Mimecast-MFC-AGG-ID: Jr55uonDNvOBOzB7--Wf_A_1796831420
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05c68629cso8639865ad.1
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 07:50:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831420; x=1797436220;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bMvTqQrNwMhXwnEc1uTrXU9lVDrOhzMPalTC9QO2QeY=;
        b=kPAd/Yb0rEa6jJs5VSKP+uh8jrb+uEcRO8KNwqj/Aey4NHiUYaLirOVK3AJVUE2wIn
         blzOCnxBDTuSB3cGho74NQlBKH/7Gbi2RGYshMngiMpxpzgh+uJuuzFLg60D/BNNnNXS
         5rpq4XHarEkXCba1mcsJ20O4JcJZq8Zzs2Bt8zJzMhGHeyuNfE5jcP7hL07461tRfaoy
         84KyX+3Y+PCDNCuAiIADaDDoLfjB4Omhh4qtAuMksSozKhZU4L3lUOiRtAErNLDxm+SJ
         zs2dqpMEf00ziVkZrBNzU6ZdmgwyUme26LGi0E76MQFlfks2Vl8psunkRuGwsjr8L0ky
         GjAg==
X-Forwarded-Encrypted: i=1; AL+hErFlB5JTZ12aeuKPw6cA14Lk7ufxqAIp3EgMTgCnwGcrIFWa7vr33pfPam8VJc1sn4Y+O1pQvg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFzlzVhV4QwH6Zvp0aGJnkGnslOPEsMJdYNKTqj3KV3XzI4e65R
	xwPBKkhb5Qngv9RKKJQmHxwiSNyK6xLGOJblxO+jP83ZKrHtMcUIto/bZ8cZ0QXGs9UNzPy/ZBE
	eL8NgQ9f4jpgOSGfktNQ47/WnzvkzpNamKDDoTXVECjSrVRYQd24cAZMqDAe5+g==
X-Gm-Gg: AZFdTZcj0w/psqLm75epomCywbg2Tn9v6GjC3k2dutjgNj2SYngvz/JZyNOHQiaqOeb
	bSYcr++HI2fulwMJDQDedcqxVZ+sZ6qDsyY0mNJpeSVMBXh2Km03u9EOHFsYU9/FyrBFjgYfbWr
	GSm3XH8NynnihHrJTrbrstDnvj59/g2TrK9EUbVUP5rAUXx+BTXIZDFWHzH95JwBs49HayFZj09
	HCS3nY6bC4T/lRBckQfGrVMBEbGvz2rWdUT1O8WhWCaJAYRCxR5qTYfnvb7us78z4sdbZgQY1K6
	BFVB65TAOAW9vQWW3G6kmVlKU2rwm0DyEBHbcqS1aoPt5jIP4THOj70sDdYC8BBaXWwR2U9vdQh
	h2fhWoAjgUPpzb+/++ug7hjWdqeXzchRO3PbuFtIN0vU5OVNBPJUJcvHyahw5xrPPzmF1eSQcXg
	==
X-Received: by 2002:a17:903:1ce:b0:2ed:18cc:d3ac with SMTP id d9443c01a7336-2f42c55e7c7mr33412015ad.16.1796831420100;
        Wed, 09 Dec 2026 07:50:20 -0800 (PST)
X-Received: by 2002:a17:903:1ce:b0:2ed:18cc:d3ac with SMTP id d9443c01a7336-2f42c55e7c7mr33411515ad.16.1796831419518;
        Wed, 09 Dec 2026 07:50:19 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm19274065ad.18.2026.12.09.07.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:50:19 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Wed, 09 Dec 2026 21:19:49 +0530
Subject: [PATCH 3/3] arm64: kexec_file: support zstd zboot images
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
In-Reply-To: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1zhdu8h9aWfdHKZqNIwL0z5RdgEE35VlO6BCZ1f1Beo_1796831420
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_075025_393417_D3726CFF 
X-CRM114-Status: GOOD (  26.31  )
X-Spam-Score: -2.8 (--)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A kernel built with CONFIG_KERNEL_ZSTD is packaged as a zstd zboot
rather than gzip. Recognise the "zstd" compression type and decompress
it with the in-kernel zstd decompressor; size discovery, signature
verification and the load path are otherwise unchanged. ZSTD_DECOMPRESS
is selected so a gzip host kernel can also load a zstd target.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/kernel/kexec_zboot.c | 81 ++++++++++++++++++++++++++++++++++-------
 kernel/Kconfig.kexec            | 11 +++---
 2 files changed, 73 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
index 1d06b14d52c0..ec3e7ef5c2a9 100644
--- a/arch/arm64/kernel/kexec_zboot.c
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -1,14 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
- * around a gzip-compressed bare arm64 Image. The bare-Image loader does not
+ * around a compressed bare arm64 Image. The bare-Image loader does not
  * recognise the wrapper, so without this loader a signed zboot image is
  * rejected at probe (-ENOEXEC) and is unusable for kexec/kdump under Secure
  * Boot.
  *
  * Like x86's bzImage, verify the PE signature over the whole file, decompress
- * the payload in the kernel, and load the Image via the normal arm64 Image
- * loader. zlib is used directly as the lib/decompress_* helpers are __init only.
+ * the payload (gzip or zstd) in the kernel, and load the Image via the normal
+ * arm64 Image loader. zlib/zstd are used directly as the lib/decompress_*
+ * helpers are __init only.
  */
 
 #define pr_fmt(fmt)	"kexec_file(zboot): " fmt
@@ -26,6 +27,7 @@
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 #include <linux/zlib.h>
+#include <linux/zstd.h>
 
 #include <asm/image.h>
 
@@ -36,7 +38,7 @@ struct arm64_zboot_header {
 	__le32	payload_offset;
 	__le32	payload_size;
 	__le32	reserved[2];
-	char	compression_type[32];	/* "gzip" */
+	char	compression_type[32];	/* "gzip" or "zstd" */
 	__le32	linux_magic;		/* LINUX_PE_MAGIC */
 	__le32	pe_header_offset;
 };
@@ -45,19 +47,29 @@ struct arm64_zboot_header {
 #define GZIP_HEADER_LEN		10
 #define GZIP_TRAILER_LEN	8
 
+/* zstd payloads carry the uncompressed size as a trailing le32. */
+#define ZBOOT_ZSTD_SIZE_LEN	4
+
 /* Sanity bound on the decompressed Image size. */
 #define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
 
+enum zboot_comp {
+	ZBOOT_COMP_GZIP,
+	ZBOOT_COMP_ZSTD,
+};
+
 /* Kept alive until the loaded segments have been copied. */
 struct arm64_zboot_loader_data {
 	void *image_buf;
 };
 
-/* Validate the header and, on success, locate the embedded gzip payload. */
+/* Validate the header; on success locate the payload and its compression. */
 static int zboot_parse(const char *buf, unsigned long len,
-		       const u8 **payload, unsigned long *payload_len)
+		       const u8 **payload, unsigned long *payload_len,
+		       enum zboot_comp *comp)
 {
 	const struct arm64_zboot_header *h = (const void *)buf;
+	enum zboot_comp c;
 	u32 off, size;
 
 	if (!buf || len < sizeof(*h))
@@ -67,27 +79,35 @@ static int zboot_parse(const char *buf, unsigned long len,
 	    memcmp(h->image_type, "zimg", sizeof(h->image_type)))
 		return -ENOEXEC;
 
-	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+	if (!strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_GZIP;
+	else if (!strncmp(h->compression_type, "zstd", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_ZSTD;
+	else
 		return -ENOEXEC;
 
 	off = le32_to_cpu(h->payload_offset);
 	size = le32_to_cpu(h->payload_size);
 
-	/* Payload (with gzip framing) must lie within the file. */
-	if (off < sizeof(*h) || off > len || size > len - off ||
-	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
+	/* Payload (with framing and trailing size) must lie in the file. */
+	if (off < sizeof(*h) || off > len || size > len - off)
+		return -ENOEXEC;
+	if (c == ZBOOT_COMP_GZIP ? size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN
+				 : size <= ZBOOT_ZSTD_SIZE_LEN)
 		return -ENOEXEC;
 
 	if (payload) {
 		*payload = (const u8 *)buf + off;
 		*payload_len = size;
 	}
+	if (comp)
+		*comp = c;
 	return 0;
 }
 
 static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
 {
-	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
+	return zboot_parse(kernel_buf, kernel_len, NULL, NULL, NULL);
 }
 
 /* Inflate a gzip stream into a pre-sized buffer and verify the trailer CRC. */
@@ -159,6 +179,35 @@ static int zboot_gunzip(const u8 *in, unsigned long in_len,
 	return 0;
 }
 
+/* Decompress one zstd frame; the trailing le32 size is not part of the frame. */
+static int zboot_unzstd(const u8 *in, unsigned long in_len,
+			void *out, unsigned long out_len)
+{
+	zstd_dctx *dctx;
+	void *workspace;
+	size_t wslen, rc;
+	int ret = -EIO;
+
+	if (in_len <= ZBOOT_ZSTD_SIZE_LEN)
+		return -EINVAL;
+	in_len -= ZBOOT_ZSTD_SIZE_LEN;
+
+	wslen = zstd_dctx_workspace_bound();
+	workspace = vmalloc(wslen);
+	if (!workspace)
+		return -ENOMEM;
+
+	dctx = zstd_init_dctx(workspace, wslen);
+	if (dctx) {
+		rc = zstd_decompress_dctx(dctx, out, out_len, in, in_len);
+		if (!zstd_is_error(rc) && rc == out_len)
+			ret = 0;
+	}
+
+	vfree(workspace);
+	return ret;
+}
+
 static void *zboot_load(struct kimage *image,
 			char *kernel, unsigned long kernel_len,
 			char *initrd, unsigned long initrd_len,
@@ -167,15 +216,16 @@ static void *zboot_load(struct kimage *image,
 	struct arm64_zboot_loader_data *ldata;
 	const u8 *payload;
 	unsigned long payload_len;
+	enum zboot_comp comp;
 	void *image_buf, *ret;
 	u32 isize;
 	int rc;
 
-	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
+	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len, &comp);
 	if (rc)
 		return ERR_PTR(rc);
 
-	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
+	/* Uncompressed size: payload's last 4 bytes (gzip ISIZE or zstd). */
 	isize = get_unaligned_le32(payload + payload_len - 4);
 	if (isize < sizeof(struct arm64_image_header) ||
 	    isize > ZBOOT_MAX_IMAGE_SIZE) {
@@ -187,7 +237,10 @@ static void *zboot_load(struct kimage *image,
 	if (!image_buf)
 		return ERR_PTR(-ENOMEM);
 
-	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	if (comp == ZBOOT_COMP_GZIP)
+		rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	else
+		rc = zboot_unzstd(payload, payload_len, image_buf, isize);
 	if (rc) {
 		pr_err("Failed to decompress payload: %d\n", rc);
 		goto err_free_buf;
diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
index 5b08d6785ec4..48c4ee10efe3 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -118,13 +118,14 @@ config KEXEC_ZBOOT
 	depends on KEXEC_FILE
 	select CRC32
 	select ZLIB_INFLATE
+	select ZSTD_DECOMPRESS
 	help
 	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
-	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
-	  for Secure Boot. The signature is verified over the whole file and the
-	  payload is decompressed in the kernel, so the signed kernel image a
-	  distribution ships can be kexec'ed, and used for kdump, without user
-	  space first unwrapping an unsigned Image.
+	  PE/COFF wrapper around a gzip- or zstd-compressed Image that
+	  distributions sign for Secure Boot. The signature is verified over the
+	  whole file and the payload is decompressed in the kernel, so the signed
+	  kernel image a distribution ships can be kexec'ed, and used for kdump,
+	  without user space first unwrapping an unsigned Image.
 
 config KEXEC_BZIMAGE_VERIFY_SIG
 	bool "Enable bzImage signature verification support"

-- 
Git-155)


