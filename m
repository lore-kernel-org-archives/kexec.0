Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36D9606A32F
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 15:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uk6dr3Id;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDQ3hPYb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:MIME-Version:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yxwl5tcTdoWYthNL8rBg9rj3GsyN5uJt4gA2vP3gD9A=; b=Uk6dr3IdR3kk2xPu+CpE6CAOMf
	UYaayzexI0/YsqcSpeE0Zm5zIUjkOTO1/bDa3+0xhJyxbtq7aa2v9IU4WAq1t01WjPJNUKHYDWj8z
	qJa9RO/6Ox2lCQL85VeD1uZQx8dx1TqX3e1YWCanWNXFR9Cn65ga89w8qr3U6EXn+MYOQQBABPnik
	s8OwrtRvGG/48S17tvhUTj2PO4IqwcmNe4jKAOj+SQJv7Z1u89SKhzJhsxVIFRKkXYz3lZuBlkcYX
	I8oamcGLUhbwDdxsLQICquat3u+Q80fVM940YxTwTOB0wh2JAUcSgUfwMIs1Eb6CQdwgbYBm/Fo9c
	IgroRZVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJvp-0000000CV2i-1dDP;
	Wed, 09 Dec 2026 15:50:13 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJvn-0000000CV20-3aMR
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 15:50:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831410;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=yxwl5tcTdoWYthNL8rBg9rj3GsyN5uJt4gA2vP3gD9A=;
	b=VDQ3hPYb1u8WOcIYA/7T6Ur70o5IqZ9s3LmMLnmIvPO1Sh8JjMDOwNwgmaPamYe58LHqZm
	3k+FcXlEL2ZRBh+VU52srotAtyq59b0q+ciPqQ3Cbr8lzcpbQvW/fWpFLnHqp+QGmmlJei
	wmhT0J9kaKstL+B2LPGq8ZQBuHYQXCE=
X-MC-Rep: binary re single
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-314-lS5DYfL9ObOwlqK0yiyxOA-1; Wed, 9 Dec 2026 15:50:07 +0000
X-MC-Unique: lS5DYfL9ObOwlqK0yiyxOA-1
X-Mimecast-MFC-AGG-ID: lS5DYfL9ObOwlqK0yiyxOA_1796831406
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd97f89731so580157a12.1
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 07:50:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831406; x=1797436206;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yxwl5tcTdoWYthNL8rBg9rj3GsyN5uJt4gA2vP3gD9A=;
        b=OcTq3cTT92wtGi+dHMXlcE2Q5Fv00pvJ9YAQU1VFb+v8YCifLP6EShUMWE4unsmDPp
         WvrUt8jh0u9ThBkwliPeHLQ8mnT8mT9r8r7gRpOfyoJ82QLBwm8EGJI9M+STxmAbtQkv
         LHTNa5wDErYz5l+EmoFbLdU29ejtFR1c5lx3ccs7WFQX1t93IhzN6imwhu52qL0hxnsT
         5Pm8zW7p5yzMKjbzfDglNHlgxaFa/zDn9J809OQFNW+Yj8Y5anmAWdtCi0eywCUSPfMi
         iq9vuxnC2jI2TePxcoESRipExcT0Z9Hh1pwf0BrGwQ90BNYWvgog2Y9ezimncZDQM0tl
         gn0g==
X-Forwarded-Encrypted: i=1; AL+hErGj7bUu/43eP4aDC7LrObSgX24VD4yLCQR1PkZgCC90d3SulWg3u8Kq8NfDQ/XIIP93lG/7SA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF6Edr96BUFc0uzAPS6G66oDUFZXLIbAvpV+p4fkOlXqdmy68Sl
	0bpVUD6kRh4LJCE4OOvNZRK+Je4jTGP133nrVKDObX3GawKzfkFuXrmJmtxi6cXfwPel5ak2iwf
	/+ucelT7mJWgBE9EwaYUYMMmDxICSZUoJKnTnyZmsOafEk+nuizNuW+9edUn6fg==
X-Gm-Gg: AZFdTZe872fM05MHvjlyc28+gXTYXZUcDrzQHyYGUAHTQN0fe63Eh+xRhETfpxiCO0y
	bhBJoKH2zHPw3gaiHWb36kB7fALoc0w6yD/WFpdNdnwDpQdRyeJ0F4ceMGBxfcVb3O01FbOGjkS
	cVrGlRoXdl629Gy+UxUOdmDhN0qqdcXgg9Kp4/xrzpZoy95uZRnpeQu7zRUe+VOGf2nyjCaOseO
	ZkIvE7jCCYir1G1eJ1n29K3A2Qsiva5+/ucHdX7/UwJJYPXiy33Ylv7vM4cW5x2CLZNOL/6oqeY
	gnRCn570FOg6K5HMWEugn6Jmw6Yqnjft2h//P1M/2ZtM91iwyH0T6fJkX8kyq5cNFa6sOGHdrBa
	FQYBRAwVuVDD3L8xFJm+32/PX3YU0Wb/P55nXth3DDZV4UnINTwJ3zT294XHNA2HOcoMLteHWIA
	==
X-Received: by 2002:a17:903:1986:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f42c58b84amr24669835ad.37.1796831405906;
        Wed, 09 Dec 2026 07:50:05 -0800 (PST)
X-Received: by 2002:a17:903:1986:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f42c58b84amr24669515ad.37.1796831405190;
        Wed, 09 Dec 2026 07:50:05 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm19274065ad.18.2026.12.09.07.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:50:04 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Wed, 09 Dec 2026 21:19:46 +0530
Message-Id: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ5EMBRG4VeRu54mV4UMryKz0PqZK6LSIkK8u
 45ZfotzTgrwgkBVcpLHJkHcFJG+ErLfZuqhpI0mzbpINZfqMM4tanRNC6/AWYn8bQq2TDGZPTr
 Zn139+TusZoBdfg+6rhsAC+62cAAAAA==
X-Change-ID: 20261209-zboot-loader-e039e58b60c0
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
X-Mimecast-MFC-PROC-ID: bC7aZkTjIx_289clbUQGcI9Q5T5UUbHaW6y_f0hX2y4_1796831406
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_075011_964501_40465ADA 
X-CRM114-Status: GOOD (  12.24  )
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

On arm64 with CONFIG_EFI_ZBOOT, the kernel a distribution installs as
/boot/vmlinuz is an EFI zboot image: a PE/COFF wrapper around a compressed
bare Image, with only the outer PE signed for Secure Boot. kexec_file_load()
has no loader for that format -- arm64 only understands the bare Image -- so a
zboot kernel is rejected at probe with -ENOEXEC and cannot be loaded. Under
Secure Boot, where kexec_file_load() is the only interface that verifies the
signature, this leaves kdump with no crash kernel.

This series adds a kexec_file loader for zboot, following the x86 bzImage
model: the whole signed file is handed to the kernel, the outer PE signature
is verified with kexec_kernel_verify_pe_sig(), the payload is decompressed in
the kernel, and the resulting Image goes through the existing arm64 Image
loader. Both formats Makefile.zboot can emit are supported: gzip (default)
and zstd (CONFIG_KERNEL_ZSTD).

  Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
  Patch 2 registers it in the arm64 kexec_file loader list.
  Patch 3 adds zstd support.

Testing (QEMU, aarch64):
  - gzip zboot with signature enforcement (lockdown on): the signed image
    loads, unsigned and tampered images are rejected, and a crash kernel
    stages (kexec_crash_loaded=1).
  - zstd zboot: the image loads and a crash kernel stages; the signature
    path is shared with gzip and unchanged.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
Mukesh Pilaniya (3):
      arm64: kexec_file: add EFI zboot image loader
      arm64: kexec_file: register the EFI zboot loader
      arm64: kexec_file: support zstd zboot images

 arch/arm64/Kconfig                     |   3 +
 arch/arm64/include/asm/kexec.h         |   3 +
 arch/arm64/kernel/Makefile             |   1 +
 arch/arm64/kernel/kexec_zboot.c        | 300 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  16 ++
 6 files changed, 326 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>


