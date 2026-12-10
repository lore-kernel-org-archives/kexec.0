Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4384606A32E
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 17:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xroMfZtn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cko7ji2B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b0Rgxb5JHvF42/e8X81bgRHB/Slnw++DZg7PbV0X4a4=; b=xroMfZtn6U0UKy9vOupWhRZA+d
	PecTBMUrteCCT9e+3TBFXI0M0sH6e20mLRAEavAZcBHHpvDP13MxFhULj4+RRAEDLFxCjSiNtSKrU
	fNcZFySVbHkCfcWGg6k0XTUxb6lPnYrubEGgagQgMmOIi36erDeAp0lrWIDzuj9HKWEADQVwLS5XE
	Bpy5ice71LadEDfx06p5A8J58obSiqHRU5yIshl4IiJhvijNZZu0THGReIiSyvcbLCgMg+vVIwaHA
	5WMiEtv0oKtvumtF2etHLz71WYpUCdvuf82Bps3028sfHLvHumqJ3K8mjPrllEGGxlghBN98Nn0ZM
	Eplw7/Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhbp-0000000G5QF-2QPz;
	Thu, 10 Dec 2026 17:07:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhbo-0000000G5Q3-1XrA;
	Thu, 10 Dec 2026 17:07:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2FDD4143B;
	Thu, 10 Dec 2026 17:07:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E060E1F00936;
	Thu, 10 Dec 2026 17:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922427;
	bh=b0Rgxb5JHvF42/e8X81bgRHB/Slnw++DZg7PbV0X4a4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cko7ji2BzJUZL5nbi4/gxAlMzl68FwRcAsPQyj+Za2EdyNT3a1SrMaPY7kpYDA04F
	 kIl/5IniQVyqDM52sFYLizDMFWZPr2lP2dG91ifMeG0iUD8IeX/JSzfJjtnYhCGyZU
	 yVOdvmWIvYFq+DBbInRgoYKvDIc5Yy50Sh0kmrow3HJs6PWdd4n0Eyp3F3L8MW2kks
	 KC4Wa1CZiPu5ZKLVZeCKFuF//Ky1BSd7oiiHTvGLWL661M4lVo0/z/Auh4dqGRB96e
	 8s0Ey9M1ggGg9Liv9dNMdjbxaIoNLmzh7ZR3n6fa/szyXelTRHHQD5CtmmSfpOq7ts
	 tXGw3/77Q994Q==
Date: Thu, 10 Dec 2026 19:07:00 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
Message-ID: <axrcNEq3lshrMbOR@kernel.org>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hu Mukesh,

On Wed, Dec 09, 2026 at 09:19:47PM +0530, Mukesh Pilaniya wrote:
> On arm64 with CONFIG_EFI_ZBOOT the installed vmlinuz is an EFI zboot
> image: a signed PE/COFF wrapper around a gzip-compressed bare Image.
> kexec_file_load() only has a loader for the bare Image, so it rejects a
> zboot file at probe with -ENOEXEC; under Secure Boot, where it is the
> only interface that verifies the signature, this leaves kdump without a
> crash kernel.
> 
> Add a kexec_file loader for zboot, like x86's bzImage: verify the PE
> signature over the whole file, decompress the gzip payload in the
> kernel, and load the resulting Image through the existing Image loader.
> 
> Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
> ---
>  arch/arm64/Kconfig              |   3 +
>  arch/arm64/kernel/Makefile      |   1 +
>  arch/arm64/kernel/kexec_zboot.c | 247 ++++++++++++++++++++++++++++++++++++++++
>  kernel/Kconfig.kexec            |  15 +++
>  4 files changed, 266 insertions(+)
> 
> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> index f28c54007cf9..3322b3d6438d 100644
> --- a/arch/arm64/Kconfig
> +++ b/arch/arm64/Kconfig
> @@ -1784,6 +1784,9 @@ config ARCH_SELECTS_KEXEC_FILE
>  	depends on KEXEC_FILE
>  	select HAVE_IMA_KEXEC_OF if IMA
>  
> +config ARCH_SUPPORTS_KEXEC_ZBOOT
> +	def_bool y
> +
>  config TRANS_TABLE
>  	def_bool y
>  	depends on HIBERNATION || KEXEC_CORE
> diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
> index fc5d1a0c38b3..3a795190cf91 100644
> --- a/arch/arm64/kernel/Makefile
> +++ b/arch/arm64/kernel/Makefile
> @@ -65,6 +65,7 @@ obj-$(CONFIG_ELF_CORE)			+= elfcore.o
>  obj-$(CONFIG_KEXEC_CORE)		+= machine_kexec.o relocate_kernel.o	\
>  					   cpu-reset.o
>  obj-$(CONFIG_KEXEC_FILE)		+= machine_kexec_file.o kexec_image.o
> +obj-$(CONFIG_KEXEC_ZBOOT)		+= kexec_zboot.o
>  obj-$(CONFIG_ARM64_RELOC_TEST)		+= arm64-reloc-test.o
>  arm64-reloc-test-y := reloc_test_core.o reloc_test_syms.o
>  obj-$(CONFIG_CRASH_DUMP)		+= crash_dump.o
> diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
> new file mode 100644
> index 000000000000..1d06b14d52c0
> --- /dev/null
> +++ b/arch/arm64/kernel/kexec_zboot.c
> @@ -0,0 +1,247 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
> + * around a gzip-compressed bare arm64 Image. The bare-Image loader does not
> + * recognise the wrapper, so without this loader a signed zboot image is
> + * rejected at probe (-ENOEXEC) and is unusable for kexec/kdump under Secure
> + * Boot.
> + *
> + * Like x86's bzImage, verify the PE signature over the whole file, decompress
> + * the payload in the kernel, and load the Image via the normal arm64 Image
> + * loader. zlib is used directly as the lib/decompress_* helpers are __init only.
> + */
> +
> +#define pr_fmt(fmt)	"kexec_file(zboot): " fmt
> +
> +#include <linux/crc32.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/kernel.h>
> +#include <linux/kexec.h>
> +#include <linux/pe.h>
> +#include <linux/sizes.h>
> +#include <linux/slab.h>
> +#include <linux/string.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +#include <linux/vmalloc.h>
> +#include <linux/zlib.h>
> +
> +#include <asm/image.h>
> +
> +/* EFI zboot header; see drivers/firmware/efi/libstub/zboot-header.S. */
> +struct arm64_zboot_header {
> +	__le32	msdos_magic;		/* "MZ" */
> +	char	image_type[4];		/* "zimg" */
> +	__le32	payload_offset;
> +	__le32	payload_size;
> +	__le32	reserved[2];
> +	char	compression_type[32];	/* "gzip" */
> +	__le32	linux_magic;		/* LINUX_PE_MAGIC */
> +	__le32	pe_header_offset;
> +};
> +
> +/* gzip framing (RFC 1952): 10-byte header, 8-byte trailer. */
> +#define GZIP_HEADER_LEN		10
> +#define GZIP_TRAILER_LEN	8
> +
> +/* Sanity bound on the decompressed Image size. */
> +#define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
> +
> +/* Kept alive until the loaded segments have been copied. */
> +struct arm64_zboot_loader_data {
> +	void *image_buf;
> +};
> +
> +/* Validate the header and, on success, locate the embedded gzip payload. */
> +static int zboot_parse(const char *buf, unsigned long len,
> +		       const u8 **payload, unsigned long *payload_len)
> +{
> +	const struct arm64_zboot_header *h = (const void *)buf;
> +	u32 off, size;
> +
> +	if (!buf || len < sizeof(*h))
> +		return -ENOEXEC;
> +
> +	if ((le32_to_cpu(h->msdos_magic) & 0xffff) != IMAGE_DOS_SIGNATURE ||
> +	    memcmp(h->image_type, "zimg", sizeof(h->image_type)))
> +		return -ENOEXEC;
> +
> +	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
> +		return -ENOEXEC;
> +
> +	off = le32_to_cpu(h->payload_offset);
> +	size = le32_to_cpu(h->payload_size);
> +
> +	/* Payload (with gzip framing) must lie within the file. */
> +	if (off < sizeof(*h) || off > len || size > len - off ||
> +	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
> +		return -ENOEXEC;
> +
> +	if (payload) {
> +		*payload = (const u8 *)buf + off;
> +		*payload_len = size;
> +	}
> +	return 0;
> +}
> +
> +static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
> +{
> +	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
> +}
> +
> +/* Inflate a gzip stream into a pre-sized buffer and verify the trailer CRC. */
> +static int zboot_gunzip(const u8 *in, unsigned long in_len,
> +			void *out, unsigned long out_len)
> +{
> +	struct z_stream_s strm = {};
> +	unsigned long hdr = GZIP_HEADER_LEN;
> +	const u8 *nul;
> +	u32 crc;
> +	int rc, flg;
> +
> +	/* gzip magic (1f 8b) + deflate method (08), then the flag byte. */
> +	if (in[0] != 0x1f || in[1] != 0x8b || in[2] != 0x08)
> +		return -EINVAL;
> +	flg = in[3];
> +
> +	if (flg & 0x04) {			/* FEXTRA */
> +		if (hdr + 2 > in_len)
> +			return -EINVAL;
> +		hdr += 2 + get_unaligned_le16(in + hdr);
> +		if (hdr > in_len)
> +			return -EINVAL;
> +	}
> +	if (flg & 0x08) {			/* FNAME */
> +		nul = memchr(in + hdr, 0, in_len - hdr);
> +		if (!nul)
> +			return -EINVAL;
> +		hdr = nul - in + 1;
> +	}
> +	if (flg & 0x10) {			/* FCOMMENT */
> +		nul = memchr(in + hdr, 0, in_len - hdr);
> +		if (!nul)
> +			return -EINVAL;
> +		hdr = nul - in + 1;
> +	}
> +	if (flg & 0x02)				/* FHCRC */
> +		hdr += 2;
> +	if (hdr > in_len - GZIP_TRAILER_LEN)
> +		return -EINVAL;
> +
> +	strm.workspace = vmalloc(zlib_inflate_workspacesize());
> +	if (!strm.workspace)
> +		return -ENOMEM;
> +
> +	rc = zlib_inflateInit2(&strm, -MAX_WBITS);
> +	if (rc != Z_OK) {
> +		vfree(strm.workspace);
> +		return -EIO;
> +	}
> +
> +	strm.next_in = (u8 *)in + hdr;
> +	strm.avail_in = in_len - hdr - GZIP_TRAILER_LEN;
> +	strm.next_out = out;
> +	strm.avail_out = out_len;
> +
> +	rc = zlib_inflate(&strm, Z_FINISH);
> +	zlib_inflateEnd(&strm);
> +	vfree(strm.workspace);
> +
> +	if (rc != Z_STREAM_END || strm.total_out != out_len)
> +		return -EIO;
> +
> +	/* Check the payload against the gzip trailer CRC32. */
> +	crc = crc32_le(~0, out, out_len) ^ ~0;
> +	if (crc != get_unaligned_le32(in + in_len - GZIP_TRAILER_LEN))
> +		return -EBADMSG;
> +
> +	return 0;
> +}
> +
> +static void *zboot_load(struct kimage *image,
> +			char *kernel, unsigned long kernel_len,
> +			char *initrd, unsigned long initrd_len,
> +			char *cmdline, unsigned long cmdline_len)
> +{
> +	struct arm64_zboot_loader_data *ldata;
> +	const u8 *payload;
> +	unsigned long payload_len;
> +	void *image_buf, *ret;
> +	u32 isize;
> +	int rc;
> +
> +	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
> +	if (rc)
> +		return ERR_PTR(rc);
> +
> +	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
> +	isize = get_unaligned_le32(payload + payload_len - 4);
> +	if (isize < sizeof(struct arm64_image_header) ||
> +	    isize > ZBOOT_MAX_IMAGE_SIZE) {
> +		pr_err("Implausible decompressed size %u\n", isize);
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	image_buf = vmalloc(isize);
> +	if (!image_buf)
> +		return ERR_PTR(-ENOMEM);
> +
> +	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
> +	if (rc) {
> +		pr_err("Failed to decompress payload: %d\n", rc);
> +		goto err_free_buf;
> +	}
> +
> +	/* The decompressed payload must be a bare arm64 Image. */
> +	rc = kexec_image_ops.probe(image_buf, isize);
> +	if (rc) {
> +		pr_err("Decompressed payload is not an arm64 Image\n");
> +		goto err_free_buf;
> +	}
> +
> +	kexec_dprintk("Inflated %lu byte payload into %u byte Image\n",
> +		      payload_len, isize);
> +
> +	ldata = kzalloc_obj(*ldata);
> +	if (!ldata) {
> +		rc = -ENOMEM;
> +		goto err_free_buf;
> +	}
> +
> +	/* Hand the decompressed Image to the normal arm64 Image loader. */
> +	ret = kexec_image_ops.load(image, image_buf, isize, initrd, initrd_len,
> +				   cmdline, cmdline_len);
> +	if (IS_ERR(ret)) {
> +		rc = PTR_ERR(ret);
> +		kfree(ldata);
> +		goto err_free_buf;
> +	}
> +
> +	/* image_buf is now a kexec segment; freed in zboot_cleanup(). */
> +	ldata->image_buf = image_buf;
> +	return ldata;
> +
> +err_free_buf:
> +	vfree(image_buf);
> +	return ERR_PTR(rc);
> +}
> +
> +static int zboot_cleanup(void *loader_data)
> +{
> +	struct arm64_zboot_loader_data *ldata = loader_data;
> +
> +	if (ldata)
> +		vfree(ldata->image_buf);
> +
> +	return 0;
> +}
> +
> +const struct kexec_file_ops kexec_zboot_ops = {
> +	.probe = zboot_probe,
> +	.load = zboot_load,
> +	.cleanup = zboot_cleanup,
> +#ifdef CONFIG_KEXEC_IMAGE_VERIFY_SIG
> +	.verify_sig = kexec_kernel_verify_pe_sig,
> +#endif
> +};
> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
> index b7e29e4d4ad0..5b08d6785ec4 100644
> --- a/kernel/Kconfig.kexec
> +++ b/kernel/Kconfig.kexec
> @@ -111,6 +111,21 @@ config KEXEC_IMAGE_VERIFY_SIG
>  config ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
>  	bool
>  
> +config KEXEC_ZBOOT
> +	bool "Enable loading EFI zboot images with kexec_file_load() (ARM)"

Does it have to be user visible option at all?

And if yes, can you move it so it won't be between two bzimage
configurations.

> +	default y
> +	depends on ARCH_SUPPORTS_KEXEC_ZBOOT
> +	depends on KEXEC_FILE
> +	select CRC32
> +	select ZLIB_INFLATE
> +	help
> +	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
> +	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
> +	  for Secure Boot. The signature is verified over the whole file and the
> +	  payload is decompressed in the kernel, so the signed kernel image a
> +	  distribution ships can be kexec'ed, and used for kdump, without user
> +	  space first unwrapping an unsigned Image.
> +
>  config KEXEC_BZIMAGE_VERIFY_SIG
>  	bool "Enable bzImage signature verification support"
>  	depends on ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
> 
> -- 
> Git-155)
> 

-- 
Sincerely yours,
Mike.

