Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9839D606A329
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 07:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3AP3vn7F;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=h2qwD7Nz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vcYiSOk66ZiKOIQKKHs2s4O0IWAJBRyJVExUXlwXyGk=; b=3AP3vn7FEwu3AZ
	6Quw6QoRc9g/nzvgZF8C2WJ8w2mLM7f00pL8TM2swlLEtL7dj17McKbXcLfhtItp2/lTD1qvJ07Pw
	FvMnYOPsxhtyC+zqkCk/y6jurcaLnirju7wKh/HrN1yIm65K276+ZlhmruwVzDwGGz9n4sb3M4zwY
	qBZwVApaZfXHSEstKCkFkeOyR33eHk+X0nWB7cgJkVT131q/bumhZdWZPq0qY6ixxhPrTDiIPEH5v
	m+k1rOcRyje3qvYfjFW5rM2dmhgBwCdzK/FHus0R4TjOEK3oxA7ZHETm/TEWa7aa7pVzlkwUYMyWG
	Zd2Bu9eeFmuo7kNUMIDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Wi-00000006TaD-0ERn;
	Mon, 14 Dec 2026 07:31:16 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Vn-00000006SLE-15gC
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 07:30:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797233419;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vcYiSOk66ZiKOIQKKHs2s4O0IWAJBRyJVExUXlwXyGk=;
	b=h2qwD7Nzrw3gUYIaO2nXFg7YLOq0lbxUpkh+kuh2cwbL9j5zxF9RXDhK0DXHtz8RHRiPmc
	hztIKklD1Dvc02pPM+5IRpabtiY6FBIemWSpqX4DVXU85MxmOsIF3ZdWB6Abu1MqVvTuGy
	yo8h6Cq7gZ2s/VVQEhnGUa0Z7ODLbHk=
X-MC-Rep: binary re single
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-687-yFPFktClN-KlNMxetz43kw-1; Mon, 14 Dec 2026 07:30:15 +0000
X-MC-Unique: yFPFktClN-KlNMxetz43kw-1
X-Mimecast-MFC-AGG-ID: yFPFktClN-KlNMxetz43kw_1797233414
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so959018a12.0
        for <kexec@lists.infradead.org>; Sun, 13 Dec 2026 23:30:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233414; x=1797838214;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vcYiSOk66ZiKOIQKKHs2s4O0IWAJBRyJVExUXlwXyGk=;
        b=pRxohCkfpvwjm5c3cjqByDerDje2IOPkcN7u2HTm8oby9T6inH67ubwAfO8hoP+HXX
         FnCb7kqSnB2PcV++rVw89elsXdAscrmpfyH1AoSQL9+SpkcvmTzuB/oCMJEQg/ZOD7BJ
         5epaxY1wf8JvfX7gR7myP/trT+FaA1W4UVMAZHsEVsohbjJNvRpfcluz4SyySsWPowGx
         YSPt5dL2TEcyQqq1Y95XXPtDB2PrYanfq0Ds9MGdjrpeE5MPni2DokESY3OT8pNMlOfu
         T6dlfNaj1TINHXHKTA8JQNoEuVn6EwZj7/KNPWvGlrTM6ejmGaGEPgOdi6l2NbLs+vGI
         19KA==
X-Forwarded-Encrypted: i=1; AL+hErFMlngXXVq/3i6VlNhTliq9MAlVTqVoMsGTpPJLLk/ebaGBJ8o3V32PVxCMa5RuoggrBMXtXA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/V/icDeFqsoMsf4Z1OWr6XdznoAnaU3L9GckkOWApC9HwpVsYr
	e9WgiFAEjlLP1BR7kGn0jrLFL+az1Oa9tuR8/5IiwdnQCNXvVP0k3PgOXvlUO32lmtX0Szg8Y6o
	5/nzbCXLBbMwY0RYlnH7mBw7a/6Z0Mb6xrqlDBEd47FZgofaq3XHCVetb9+krSA==
X-Gm-Gg: AZFdTZfYJEq1BgZlVSIcZsxk5sljXF825UWzu99l68XbRpNuWUmWE+nISoXPPLhyJb7
	42w0XveCKWW1qCLqMQw1ROIbjNBCODyNrxsbO9fjZPZS5FBw5DI5H0eYpGjMbhzN1Xto7z/2oVu
	haS55myd7oDAs72p3mq4YMCFL2Gmn8tF6ADPLnPz/KC7OnNFjFjYjw+5rMcClDKtnCvg69EPrvw
	nKyqEOauo3EfF5vCdoZyozXcTw0xgF4/gazUtrDnSEtGL7zwR6+9HovqWtPNT0CzaNPBX/hunzG
	3Gvy0ynnG9BrCry6xz7kVPPwtMw0i7wo28yCM+xOuwSzqpojxJai0Nx036gheXuuIdTky0nrp9Z
	KT8HtgqroH78z1LNWu5kunQKDqHaGdzxHn7oUnXVWVCpbYp5ttQy7WO/P52IRSJvP2+mJ
X-Received: by 2002:a05:6a21:e58d:b0:425:2daa:6284 with SMTP id adf61e73a8af0-4252daa6655mr1172101637.30.1797233413522;
        Sun, 13 Dec 2026 23:30:13 -0800 (PST)
X-Received: by 2002:a05:6a21:e58d:b0:425:2daa:6284 with SMTP id adf61e73a8af0-4252daa6655mr1172072637.30.1797233412847;
        Sun, 13 Dec 2026 23:30:12 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbb6e8fasm2724412a12.1.2026.12.13.23.30.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 23:30:12 -0800 (PST)
Message-ID: <21d3e5f8-55c3-4c81-9df5-acfb5d21b239@redhat.com>
Date: Mon, 14 Dec 2026 13:00:06 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
To: Mike Rapoport <rppt@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
 <axrcNEq3lshrMbOR@kernel.org>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <axrcNEq3lshrMbOR@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: oy1rRYjGFwoVY2ZnWZJa-OAnqqbUM_XGRA38-YI1zxw_1797233414
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_233019_474948_D3384593 
X-CRM114-Status: GOOD (  32.46  )
X-Spam-Score: -3.8 (---)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,
Thanks for reviewing, please check inline comments.

On 10/12/26 10:37 pm, Mike Rapoport wrote:
> Hu Mukesh,
> 
> On Wed, Dec 09, 2026 at 09:19:47PM +0530, Mukesh Pilaniya wrote:
>> On arm64 with CONFIG_EFI_ZBOOT the installed vmlinuz is an EFI zboot
>> image: a signed PE/COFF wrapper around a gzip-compressed bare Image.
>> kexec_file_load() only has a loader for the bare Image, so it rejects a
>> zboot file at probe with -ENOEXEC; under Secure Boot, where it is the
>> only interface that verifies the signature, this leaves kdump without a
>> crash kernel.
>>
>> Add a kexec_file loader for zboot, like x86's bzImage: verify the PE
>> signature over the whole file, decompress the gzip payload in the
>> kernel, and load the resulting Image through the existing Image loader.
>>
>> Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
>> ---
>>  arch/arm64/Kconfig              |   3 +
>>  arch/arm64/kernel/Makefile      |   1 +
>>  arch/arm64/kernel/kexec_zboot.c | 247 ++++++++++++++++++++++++++++++++++++++++
>>  kernel/Kconfig.kexec            |  15 +++
>>  4 files changed, 266 insertions(+)
>>
>> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
>> index f28c54007cf9..3322b3d6438d 100644
>> --- a/arch/arm64/Kconfig
>> +++ b/arch/arm64/Kconfig
>> @@ -1784,6 +1784,9 @@ config ARCH_SELECTS_KEXEC_FILE
>>  	depends on KEXEC_FILE
>>  	select HAVE_IMA_KEXEC_OF if IMA
>>  
>> +config ARCH_SUPPORTS_KEXEC_ZBOOT
>> +	def_bool y
>> +
>>  config TRANS_TABLE
>>  	def_bool y
>>  	depends on HIBERNATION || KEXEC_CORE
>> diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
>> index fc5d1a0c38b3..3a795190cf91 100644
>> --- a/arch/arm64/kernel/Makefile
>> +++ b/arch/arm64/kernel/Makefile
>> @@ -65,6 +65,7 @@ obj-$(CONFIG_ELF_CORE)			+= elfcore.o
>>  obj-$(CONFIG_KEXEC_CORE)		+= machine_kexec.o relocate_kernel.o	\
>>  					   cpu-reset.o
>>  obj-$(CONFIG_KEXEC_FILE)		+= machine_kexec_file.o kexec_image.o
>> +obj-$(CONFIG_KEXEC_ZBOOT)		+= kexec_zboot.o
>>  obj-$(CONFIG_ARM64_RELOC_TEST)		+= arm64-reloc-test.o
>>  arm64-reloc-test-y := reloc_test_core.o reloc_test_syms.o
>>  obj-$(CONFIG_CRASH_DUMP)		+= crash_dump.o
>> diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
>> new file mode 100644
>> index 000000000000..1d06b14d52c0
>> --- /dev/null
>> +++ b/arch/arm64/kernel/kexec_zboot.c
>> @@ -0,0 +1,247 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
>> + * around a gzip-compressed bare arm64 Image. The bare-Image loader does not
>> + * recognise the wrapper, so without this loader a signed zboot image is
>> + * rejected at probe (-ENOEXEC) and is unusable for kexec/kdump under Secure
>> + * Boot.
>> + *
>> + * Like x86's bzImage, verify the PE signature over the whole file, decompress
>> + * the payload in the kernel, and load the Image via the normal arm64 Image
>> + * loader. zlib is used directly as the lib/decompress_* helpers are __init only.
>> + */
>> +
>> +#define pr_fmt(fmt)	"kexec_file(zboot): " fmt
>> +
>> +#include <linux/crc32.h>
>> +#include <linux/err.h>
>> +#include <linux/errno.h>
>> +#include <linux/kernel.h>
>> +#include <linux/kexec.h>
>> +#include <linux/pe.h>
>> +#include <linux/sizes.h>
>> +#include <linux/slab.h>
>> +#include <linux/string.h>
>> +#include <linux/types.h>
>> +#include <linux/unaligned.h>
>> +#include <linux/vmalloc.h>
>> +#include <linux/zlib.h>
>> +
>> +#include <asm/image.h>
>> +
>> +/* EFI zboot header; see drivers/firmware/efi/libstub/zboot-header.S. */
>> +struct arm64_zboot_header {
>> +	__le32	msdos_magic;		/* "MZ" */
>> +	char	image_type[4];		/* "zimg" */
>> +	__le32	payload_offset;
>> +	__le32	payload_size;
>> +	__le32	reserved[2];
>> +	char	compression_type[32];	/* "gzip" */
>> +	__le32	linux_magic;		/* LINUX_PE_MAGIC */
>> +	__le32	pe_header_offset;
>> +};
>> +
>> +/* gzip framing (RFC 1952): 10-byte header, 8-byte trailer. */
>> +#define GZIP_HEADER_LEN		10
>> +#define GZIP_TRAILER_LEN	8
>> +
>> +/* Sanity bound on the decompressed Image size. */
>> +#define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
>> +
>> +/* Kept alive until the loaded segments have been copied. */
>> +struct arm64_zboot_loader_data {
>> +	void *image_buf;
>> +};
>> +
>> +/* Validate the header and, on success, locate the embedded gzip payload. */
>> +static int zboot_parse(const char *buf, unsigned long len,
>> +		       const u8 **payload, unsigned long *payload_len)
>> +{
>> +	const struct arm64_zboot_header *h = (const void *)buf;
>> +	u32 off, size;
>> +
>> +	if (!buf || len < sizeof(*h))
>> +		return -ENOEXEC;
>> +
>> +	if ((le32_to_cpu(h->msdos_magic) & 0xffff) != IMAGE_DOS_SIGNATURE ||
>> +	    memcmp(h->image_type, "zimg", sizeof(h->image_type)))
>> +		return -ENOEXEC;
>> +
>> +	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
>> +		return -ENOEXEC;
>> +
>> +	off = le32_to_cpu(h->payload_offset);
>> +	size = le32_to_cpu(h->payload_size);
>> +
>> +	/* Payload (with gzip framing) must lie within the file. */
>> +	if (off < sizeof(*h) || off > len || size > len - off ||
>> +	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
>> +		return -ENOEXEC;
>> +
>> +	if (payload) {
>> +		*payload = (const u8 *)buf + off;
>> +		*payload_len = size;
>> +	}
>> +	return 0;
>> +}
>> +
>> +static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
>> +{
>> +	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
>> +}
>> +
>> +/* Inflate a gzip stream into a pre-sized buffer and verify the trailer CRC. */
>> +static int zboot_gunzip(const u8 *in, unsigned long in_len,
>> +			void *out, unsigned long out_len)
>> +{
>> +	struct z_stream_s strm = {};
>> +	unsigned long hdr = GZIP_HEADER_LEN;
>> +	const u8 *nul;
>> +	u32 crc;
>> +	int rc, flg;
>> +
>> +	/* gzip magic (1f 8b) + deflate method (08), then the flag byte. */
>> +	if (in[0] != 0x1f || in[1] != 0x8b || in[2] != 0x08)
>> +		return -EINVAL;
>> +	flg = in[3];
>> +
>> +	if (flg & 0x04) {			/* FEXTRA */
>> +		if (hdr + 2 > in_len)
>> +			return -EINVAL;
>> +		hdr += 2 + get_unaligned_le16(in + hdr);
>> +		if (hdr > in_len)
>> +			return -EINVAL;
>> +	}
>> +	if (flg & 0x08) {			/* FNAME */
>> +		nul = memchr(in + hdr, 0, in_len - hdr);
>> +		if (!nul)
>> +			return -EINVAL;
>> +		hdr = nul - in + 1;
>> +	}
>> +	if (flg & 0x10) {			/* FCOMMENT */
>> +		nul = memchr(in + hdr, 0, in_len - hdr);
>> +		if (!nul)
>> +			return -EINVAL;
>> +		hdr = nul - in + 1;
>> +	}
>> +	if (flg & 0x02)				/* FHCRC */
>> +		hdr += 2;
>> +	if (hdr > in_len - GZIP_TRAILER_LEN)
>> +		return -EINVAL;
>> +
>> +	strm.workspace = vmalloc(zlib_inflate_workspacesize());
>> +	if (!strm.workspace)
>> +		return -ENOMEM;
>> +
>> +	rc = zlib_inflateInit2(&strm, -MAX_WBITS);
>> +	if (rc != Z_OK) {
>> +		vfree(strm.workspace);
>> +		return -EIO;
>> +	}
>> +
>> +	strm.next_in = (u8 *)in + hdr;
>> +	strm.avail_in = in_len - hdr - GZIP_TRAILER_LEN;
>> +	strm.next_out = out;
>> +	strm.avail_out = out_len;
>> +
>> +	rc = zlib_inflate(&strm, Z_FINISH);
>> +	zlib_inflateEnd(&strm);
>> +	vfree(strm.workspace);
>> +
>> +	if (rc != Z_STREAM_END || strm.total_out != out_len)
>> +		return -EIO;
>> +
>> +	/* Check the payload against the gzip trailer CRC32. */
>> +	crc = crc32_le(~0, out, out_len) ^ ~0;
>> +	if (crc != get_unaligned_le32(in + in_len - GZIP_TRAILER_LEN))
>> +		return -EBADMSG;
>> +
>> +	return 0;
>> +}
>> +
>> +static void *zboot_load(struct kimage *image,
>> +			char *kernel, unsigned long kernel_len,
>> +			char *initrd, unsigned long initrd_len,
>> +			char *cmdline, unsigned long cmdline_len)
>> +{
>> +	struct arm64_zboot_loader_data *ldata;
>> +	const u8 *payload;
>> +	unsigned long payload_len;
>> +	void *image_buf, *ret;
>> +	u32 isize;
>> +	int rc;
>> +
>> +	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
>> +	if (rc)
>> +		return ERR_PTR(rc);
>> +
>> +	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
>> +	isize = get_unaligned_le32(payload + payload_len - 4);
>> +	if (isize < sizeof(struct arm64_image_header) ||
>> +	    isize > ZBOOT_MAX_IMAGE_SIZE) {
>> +		pr_err("Implausible decompressed size %u\n", isize);
>> +		return ERR_PTR(-EINVAL);
>> +	}
>> +
>> +	image_buf = vmalloc(isize);
>> +	if (!image_buf)
>> +		return ERR_PTR(-ENOMEM);
>> +
>> +	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
>> +	if (rc) {
>> +		pr_err("Failed to decompress payload: %d\n", rc);
>> +		goto err_free_buf;
>> +	}
>> +
>> +	/* The decompressed payload must be a bare arm64 Image. */
>> +	rc = kexec_image_ops.probe(image_buf, isize);
>> +	if (rc) {
>> +		pr_err("Decompressed payload is not an arm64 Image\n");
>> +		goto err_free_buf;
>> +	}
>> +
>> +	kexec_dprintk("Inflated %lu byte payload into %u byte Image\n",
>> +		      payload_len, isize);
>> +
>> +	ldata = kzalloc_obj(*ldata);
>> +	if (!ldata) {
>> +		rc = -ENOMEM;
>> +		goto err_free_buf;
>> +	}
>> +
>> +	/* Hand the decompressed Image to the normal arm64 Image loader. */
>> +	ret = kexec_image_ops.load(image, image_buf, isize, initrd, initrd_len,
>> +				   cmdline, cmdline_len);
>> +	if (IS_ERR(ret)) {
>> +		rc = PTR_ERR(ret);
>> +		kfree(ldata);
>> +		goto err_free_buf;
>> +	}
>> +
>> +	/* image_buf is now a kexec segment; freed in zboot_cleanup(). */
>> +	ldata->image_buf = image_buf;
>> +	return ldata;
>> +
>> +err_free_buf:
>> +	vfree(image_buf);
>> +	return ERR_PTR(rc);
>> +}
>> +
>> +static int zboot_cleanup(void *loader_data)
>> +{
>> +	struct arm64_zboot_loader_data *ldata = loader_data;
>> +
>> +	if (ldata)
>> +		vfree(ldata->image_buf);
>> +
>> +	return 0;
>> +}
>> +
>> +const struct kexec_file_ops kexec_zboot_ops = {
>> +	.probe = zboot_probe,
>> +	.load = zboot_load,
>> +	.cleanup = zboot_cleanup,
>> +#ifdef CONFIG_KEXEC_IMAGE_VERIFY_SIG
>> +	.verify_sig = kexec_kernel_verify_pe_sig,
>> +#endif
>> +};
>> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
>> index b7e29e4d4ad0..5b08d6785ec4 100644
>> --- a/kernel/Kconfig.kexec
>> +++ b/kernel/Kconfig.kexec
>> @@ -111,6 +111,21 @@ config KEXEC_IMAGE_VERIFY_SIG
>>  config ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
>>  	bool
>>  
>> +config KEXEC_ZBOOT
>> +	bool "Enable loading EFI zboot images with kexec_file_load() (ARM)"
> 
> Does it have to be user visible option at all?
> 
> And if yes, can you move it so it won't be between two bzimage
> configurations.


Placement fixed in v2 — KEXEC_ZBOOT is now after the
KEXEC_BZIMAGE_VERIFY_SIG
pair (kernel/Kconfig.kexec:123), no longer between
ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG and KEXEC_BZIMAGE_VERIFY_SIG.

On visibility: I kept it as a prompted bool default y to match
KEXEC_IMAGE_VERIFY_SIG/KEXEC_BZIMAGE_VERIFY_SIG and to allow opt-out
of the decompressor selects. If you prefer it hidden, I can make it a
hidden bool with default y and have arch select it — please let me know
your preference and I'll respin.

Link to v2:
https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com

> 
>> +	default y
>> +	depends on ARCH_SUPPORTS_KEXEC_ZBOOT
>> +	depends on KEXEC_FILE
>> +	select CRC32
>> +	select ZLIB_INFLATE
>> +	help
>> +	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
>> +	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
>> +	  for Secure Boot. The signature is verified over the whole file and the
>> +	  payload is decompressed in the kernel, so the signed kernel image a
>> +	  distribution ships can be kexec'ed, and used for kdump, without user
>> +	  space first unwrapping an unsigned Image.
>> +
>>  config KEXEC_BZIMAGE_VERIFY_SIG
>>  	bool "Enable bzImage signature verification support"
>>  	depends on ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
>>
>> -- 
>> Git-155)
>>
> 

-- 
Regards,
Mukesh Pilaniya


