Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B65E606A331
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 12:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JKRlDT/m;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FqqvPSox
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9xPn8JzUVCPZjYvcI/twUAdMeXtgZm9067JmMJ2jRvc=; b=JKRlDT/mEPBA7O
	R4FWm8G8CSILws5axUHK5TlqP0ZQUT5ABDNGKBPUpJ4vXejwvcysg7KeHf1+lr9RXUa9aeenXGl2G
	I/nCRq5hC2kOVhOUdhuY3P87pzqpKi636QA/6yKMjtmXvh5BaL1F8RUQTSXIsxM9ff2VUFFt8ae4i
	dJscK3yXwFUUmHU33T9nGzbuIEpqNgTLcn9MYmFF3muXT0g6xt8mPeszNd1aG3OQ/+9KnYNyBQG7T
	E0isYiTwjix4A8M3yISrv0j/objghnWghiEUF3fGoMUkVxxY+AfnqlNIPbBBXzjRg9XRZvrJE9ulw
	OrukAYQI7+tS6Uto60xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1S-0000000Gnog-4A3g;
	Thu, 17 Dec 2026 12:55:50 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1Q-0000000GnmD-1aFF
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 12:55:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797512147;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9xPn8JzUVCPZjYvcI/twUAdMeXtgZm9067JmMJ2jRvc=;
	b=FqqvPSoxjiRFshKvjuBYwOLwBkgV2ScJIWBfn5OsSa8WZH9sxXbJ7lEezRiVLhkowkItkW
	CZOoTY7068Eze62kQetkJ3WPw18csEDGhxgrZdGntwI1dXWXEv/heexytsDT6KoTSAeK3V
	wXyQ2M+bgE8FKvIfSBuarrNbvSOH2FM=
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-477-d8O-dsZWMm-7v5w6DJJDwg-1; Thu, 17 Dec 2026 12:55:45 +0000
X-MC-Unique: d8O-dsZWMm-7v5w6DJJDwg-1
X-Mimecast-MFC-AGG-ID: d8O-dsZWMm-7v5w6DJJDwg_1797512145
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8eab13d75efso451934b3a.3
        for <kexec@lists.infradead.org>; Thu, 17 Dec 2026 04:55:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512145; x=1798116945;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9xPn8JzUVCPZjYvcI/twUAdMeXtgZm9067JmMJ2jRvc=;
        b=ZVd8IFS5ukjH2GjlJ1a4EjCGNmvWxxfOUHLoT4LA41+ArvOH+bq+nuJoMFY+FAHXel
         xOOpZ55cqCAfooKxosGAX7a9yKP0Q6514TTEvqNxKGCBPOYhVq9kae5OuURaD4+qoP/k
         nMCMoh3/jhsOqZ+95LSuQuw+iY3LbLFIQwVibsfCuQIOax9Mm8UZX9gdMQQ9tfqYJcLB
         XtxRfnHrCOBzQ+DRL2tp3ZWKv8eq6026MYREwTsJwaETKKtTW6mBDSFIpawpQ0zo6T1E
         eEMLjLH7SOGfboHxtGqIL3ZiHytsyGjm+ZrMmhKopEG0KKl478s9wqvFGWrHpGc3CTe6
         j7nw==
X-Forwarded-Encrypted: i=1; AL+hErF2zHS1OJFV630ImFpNEKUuWO6gfijXyqxTKlVNhG1YOP3H0Qa9bXIHitojzSABKJYvg1KFtg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEUi3yMkmd+EG5Xf5UesdZbw/0vGAdS1s1Se8jN3v3AXDrPnpJo
	Su8vY7jnV+/E35mVlLoPomZy4H0K25L3jF8BRckPW+hQYYaB5huvSnTvrVt6iQv9TCjINwwa9Dg
	3s75VZfKmZ4V6GM0GD32z+P63gK/DZJGngWXFqbTvhX/B88VRveN4/s7XE3SbfA==
X-Gm-Gg: AZFdTZfhEfgPKRC6mZxwlmUpyNsCzu4cgvlr9t+rkUMjSbkfNYLPViq+2PDkO3ciE+u
	p7NztBjDZuL2SpNsHxHP0YXjbQhFcn5PypU6nhDCzqhOHBzZ+td8lyjcvVdeB7dnbmnDgU221Dh
	bxbK/sNqTyvimoXbePW4wtbfSq/X6xuLZep/ehlyX60d8RVwPlhy5dZBkJncCBMh8S7x1Uz/1kS
	3VqcGZvhFoKuCFlQeEPMoBlUO4MfEi1Qy06oGdnBT+K8swf1cq+Y0oYr+3p77ZQuIq5qQVYqU4e
	gXK2VuH78E4zdirTV/zqSnxPi2Lq8bigZDM34VTAYTqzJIgQ2MSisurICZ/D7NNoD8SMtqkFE0S
	Xi2M89di+pyntFfJsBVpFpZa1HLUF6508lWz82KGPcbau7pO2JCu8e1spoGt0jP5SPt9tyjC5dP
	g=
X-Received: by 2002:a05:6a00:3d56:b0:8e2:aea0:116b with SMTP id d2e1a72fcca58-8f212995480mr1478278b3a.58.1797512144581;
        Thu, 17 Dec 2026 04:55:44 -0800 (PST)
X-Received: by 2002:a05:6a00:3d56:b0:8e2:aea0:116b with SMTP id d2e1a72fcca58-8f212995480mr1478249b3a.58.1797512144057;
        Thu, 17 Dec 2026 04:55:44 -0800 (PST)
Received: from [127.0.0.1] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8270505b3a.53.2026.12.17.04.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:55:43 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 17 Dec 2026 18:25:22 +0530
Subject: [PATCH v3 1/3] arm64: kexec_file: add EFI zboot image loader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-zboot-loader-v3-1-3937e270e58a@redhat.com>
References: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
In-Reply-To: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: I6hKAV_y83eQGMf8ufs2AP6ssj2ANKG3Guz1xkQCutQ_1797512145
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045548_496178_68065E66 
X-CRM114-Status: GOOD (  26.56  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64 with CONFIG_EFI_ZBOOT the installed vmlinuz is an EFI zboot
image: a signed PE/COFF wrapper around a gzip-compressed bare Image.
kexec_file_load() only has a loader for the bare Image, so it rejects a
zboot file at probe with -ENOEXEC; under Secure Boot, where it is the
only interface that verifies the signature, this leaves kdump without a
crash kernel.

Add a kexec_file loader for zboot, enabled by the new CONFIG_KEXEC_ZBOOT
option: verify the PE signature over the whole file, decompress the gzip
payload in the kernel, and load the resulting Image through the existing
Image loader.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/Kconfig              |   1 +
 arch/arm64/kernel/Makefile      |   1 +
 arch/arm64/kernel/kexec_zboot.c | 271 ++++++++++++++++++++++++++++++++++++++++
 kernel/Kconfig.kexec            |  10 ++
 4 files changed, 283 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index f28c54007cf9..1aca2e8a92ec 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -91,6 +91,7 @@ config ARM64
 	select ARCH_SUPPORTS_KEXEC_HANDOVER
 	select ARCH_SUPPORTS_KEXEC_IMAGE_VERIFY_SIG
 	select ARCH_SUPPORTS_KEXEC_SIG
+	select ARCH_SUPPORTS_KEXEC_ZBOOT
 	select ARCH_SUPPORTS_RMM
 	select ARCH_SUPPORTS_RT
 	select ARCH_SUPPORTS_SCHED_SMT
diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
index fc5d1a0c38b3..3a795190cf91 100644
--- a/arch/arm64/kernel/Makefile
+++ b/arch/arm64/kernel/Makefile
@@ -65,6 +65,7 @@ obj-$(CONFIG_ELF_CORE)			+= elfcore.o
 obj-$(CONFIG_KEXEC_CORE)		+= machine_kexec.o relocate_kernel.o	\
 					   cpu-reset.o
 obj-$(CONFIG_KEXEC_FILE)		+= machine_kexec_file.o kexec_image.o
+obj-$(CONFIG_KEXEC_ZBOOT)		+= kexec_zboot.o
 obj-$(CONFIG_ARM64_RELOC_TEST)		+= arm64-reloc-test.o
 arm64-reloc-test-y := reloc_test_core.o reloc_test_syms.o
 obj-$(CONFIG_CRASH_DUMP)		+= crash_dump.o
diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
new file mode 100644
index 000000000000..e7b4315d4594
--- /dev/null
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -0,0 +1,271 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
+ * around a gzip-compressed arm64 Image. Verify the signature over the whole
+ * file, decompress the payload, and load the Image with the arm64 Image
+ * loader. zlib is used directly as the lib/decompress_* helpers are __init
+ * only.
+ */
+
+#define pr_fmt(fmt)	"kexec_file(zboot): " fmt
+
+#include <linux/crc32.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/kexec.h>
+#include <linux/overflow.h>
+#include <linux/pe.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+#include <linux/vmalloc.h>
+#include <linux/zlib.h>
+
+#include <asm/image.h>
+
+/* EFI zboot header; see drivers/firmware/efi/libstub/zboot-header.S. */
+struct arm64_zboot_header {
+	__le32	msdos_magic;		/* "MZ" */
+	char	image_type[4];		/* "zimg" */
+	__le32	payload_offset;
+	__le32	payload_size;
+	__le64	load_size;		/* decompressed Image size */
+	char	compression_type[32];	/* "gzip" */
+	__le32	linux_magic;		/* LINUX_PE_MAGIC */
+	__le32	pe_header_offset;
+};
+
+static_assert(sizeof(struct arm64_zboot_header) == 0x40);
+
+/* gzip framing (RFC 1952): 10-byte header, 8-byte trailer. */
+#define GZIP_HEADER_LEN		10
+#define GZIP_TRAILER_LEN	8
+
+/* Sanity bound on the decompressed Image size. */
+#define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
+
+/* Kept alive until the loaded segments have been copied. */
+struct arm64_zboot_loader_data {
+	void *image_buf;
+};
+
+/* Validate the header and locate the gzip payload. */
+static int zboot_parse(const char *buf, unsigned long len,
+		       const u8 **payload, unsigned long *payload_len)
+{
+	const struct arm64_zboot_header *h = (const void *)buf;
+	u32 off, size;
+
+	if (!buf || len < sizeof(*h))
+		return -ENOEXEC;
+
+	if ((le32_to_cpu(h->msdos_magic) & 0xffff) != IMAGE_DOS_SIGNATURE ||
+	    memcmp(h->image_type, "zimg", sizeof(h->image_type)) ||
+	    le32_to_cpu(h->linux_magic) != LINUX_PE_MAGIC ||
+	    le32_to_cpu(h->pe_header_offset) < sizeof(*h) ||
+	    le32_to_cpu(h->pe_header_offset) >= len)
+		return -ENOEXEC;
+
+	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+		return -ENOEXEC;
+
+	off = le32_to_cpu(h->payload_offset);
+	size = le32_to_cpu(h->payload_size);
+
+	/* Payload (with gzip framing) must lie within the file. */
+	if (off < sizeof(*h) || off > len || size > len - off ||
+	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
+		return -ENOEXEC;
+
+	if (payload) {
+		*payload = (const u8 *)buf + off;
+		*payload_len = size;
+	}
+	return 0;
+}
+
+static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
+{
+	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
+}
+
+/* Inflate a gzip stream into a pre-sized buffer and check its CRC. */
+static int zboot_gunzip(const u8 *in, unsigned long in_len,
+			void *out, unsigned long out_len)
+{
+	struct z_stream_s strm = {};
+	unsigned long hdr = GZIP_HEADER_LEN;
+	const u8 *nul;
+	u32 crc;
+	int rc, flg;
+
+	/* gzip magic (1f 8b) + deflate method (08), then the flag byte. */
+	if (in[0] != 0x1f || in[1] != 0x8b || in[2] != 0x08)
+		return -EINVAL;
+	flg = in[3];
+	if (flg & 0xe0)				/* FDICT or reserved bits */
+		return -EINVAL;
+
+	if (flg & 0x04) {			/* FEXTRA */
+		if (hdr + 2 > in_len)
+			return -EINVAL;
+		hdr += 2 + get_unaligned_le16(in + hdr);
+		if (hdr > in_len)
+			return -EINVAL;
+	}
+	if (flg & 0x08) {			/* FNAME */
+		nul = memchr(in + hdr, 0, in_len - hdr);
+		if (!nul)
+			return -EINVAL;
+		hdr = nul - in + 1;
+	}
+	if (flg & 0x10) {			/* FCOMMENT */
+		nul = memchr(in + hdr, 0, in_len - hdr);
+		if (!nul)
+			return -EINVAL;
+		hdr = nul - in + 1;
+	}
+	if (flg & 0x02)				/* FHCRC */
+		hdr += 2;
+	if (hdr > in_len - GZIP_TRAILER_LEN)
+		return -EINVAL;
+
+	strm.workspace = vmalloc(zlib_inflate_workspacesize());
+	if (!strm.workspace)
+		return -ENOMEM;
+
+	rc = zlib_inflateInit2(&strm, -MAX_WBITS);
+	if (rc != Z_OK) {
+		vfree(strm.workspace);
+		return -EIO;
+	}
+
+	strm.next_in = (u8 *)in + hdr;
+	strm.avail_in = in_len - hdr - GZIP_TRAILER_LEN;
+	strm.next_out = out;
+	strm.avail_out = out_len;
+
+	rc = zlib_inflate(&strm, Z_FINISH);
+	zlib_inflateEnd(&strm);
+	vfree(strm.workspace);
+
+	if (rc != Z_STREAM_END || strm.total_out != out_len ||
+	    strm.avail_in)
+		return -EIO;
+
+	/* Check the payload against the gzip trailer CRC32. */
+	crc = crc32_le(~0, out, out_len) ^ ~0;
+	if (crc != get_unaligned_le32(in + in_len - GZIP_TRAILER_LEN))
+		return -EBADMSG;
+
+	return 0;
+}
+
+static void *zboot_load(struct kimage *image,
+			char *kernel, unsigned long kernel_len,
+			char *initrd, unsigned long initrd_len,
+			char *cmdline, unsigned long cmdline_len)
+{
+	struct arm64_zboot_loader_data *ldata;
+	struct arm64_image_header *h;
+	const u8 *payload;
+	unsigned long payload_len;
+	void *image_buf, *ret;
+	u64 image_size, text_offset, memsz;
+	u32 isize;
+	int rc;
+
+	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
+	if (rc)
+		return ERR_PTR(rc);
+
+	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
+	isize = get_unaligned_le32(payload + payload_len - 4);
+	if (isize < sizeof(struct arm64_image_header) ||
+	    isize > ZBOOT_MAX_IMAGE_SIZE) {
+		pr_err("Implausible decompressed size %u\n", isize);
+		return ERR_PTR(-EINVAL);
+	}
+
+	image_buf = vmalloc(isize);
+	if (!image_buf)
+		return ERR_PTR(-ENOMEM);
+
+	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	if (rc) {
+		pr_err("Failed to decompress payload: %d\n", rc);
+		goto err_free_buf;
+	}
+
+	/* The decompressed payload must be a bare arm64 Image. */
+	rc = kexec_image_ops.probe(image_buf, isize);
+	if (rc) {
+		pr_err("Decompressed payload is not an arm64 Image: %d\n", rc);
+		goto err_free_buf;
+	}
+
+	h = image_buf;
+	image_size = le64_to_cpu(h->image_size);
+	text_offset = le64_to_cpu(h->text_offset);
+
+	/*
+	 * image_load() drops text_offset again, so the Image must fit in
+	 * image_size; its ALIGN() also wraps near ULONG_MAX and would make
+	 * it retry the same memory hole forever.
+	 */
+	if (image_size < isize ||
+	    check_add_overflow(image_size, text_offset, &memsz) ||
+	    memsz > ULONG_MAX - (PAGE_SIZE - 1)) {
+		pr_err("Invalid size in the Image header\n");
+		rc = -EINVAL;
+		goto err_free_buf;
+	}
+
+	kexec_dprintk("Inflated %lu byte payload into %u byte Image\n",
+		      payload_len, isize);
+
+	ldata = kzalloc_obj(*ldata);
+	if (!ldata) {
+		rc = -ENOMEM;
+		goto err_free_buf;
+	}
+
+	/* Hand the decompressed Image to the normal arm64 Image loader. */
+	ret = kexec_image_ops.load(image, image_buf, isize, initrd, initrd_len,
+				   cmdline, cmdline_len);
+	if (IS_ERR(ret)) {
+		rc = PTR_ERR(ret);
+		kfree(ldata);
+		goto err_free_buf;
+	}
+
+	/* image_buf is now a kexec segment; freed in zboot_cleanup(). */
+	ldata->image_buf = image_buf;
+	return ldata;
+
+err_free_buf:
+	vfree(image_buf);
+	return ERR_PTR(rc);
+}
+
+static int zboot_cleanup(void *loader_data)
+{
+	struct arm64_zboot_loader_data *ldata = loader_data;
+
+	if (ldata)
+		vfree(ldata->image_buf);
+
+	return 0;
+}
+
+const struct kexec_file_ops kexec_zboot_ops = {
+	.probe = zboot_probe,
+	.load = zboot_load,
+	.cleanup = zboot_cleanup,
+#ifdef CONFIG_KEXEC_IMAGE_VERIFY_SIG
+	.verify_sig = kexec_kernel_verify_pe_sig,
+#endif
+};
diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
index b7e29e4d4ad0..46cc056acd8f 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -120,6 +120,16 @@ config KEXEC_BZIMAGE_VERIFY_SIG
 	help
 	  Enable bzImage signature verification support.
 
+config ARCH_SUPPORTS_KEXEC_ZBOOT
+	bool
+
+config KEXEC_ZBOOT
+	bool
+	default y if ARCH_SUPPORTS_KEXEC_ZBOOT
+	depends on KEXEC_FILE
+	select CRC32
+	select ZLIB_INFLATE
+
 config ARCH_SUPPORTS_KEXEC_JUMP
 	bool
 

-- 
Git-155)


