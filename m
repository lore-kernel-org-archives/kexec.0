Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDABF606A329
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 07:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zR0ghRje;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XeK7fNe+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FwYPveZHaEeR4HHKL5/juNaPSRVtqSU/9HbZNmQMPMc=; b=zR0ghRjedNwbo0
	BUoI4D1NtgBSpNPQZ8sa1tr99KDT01h/acOChRVRw37CgQoMzQfC10xyAI6ykzphKs48eE02OgjJw
	UVg9BvZR8MQxJtwyaxxlVcOk0/SBlWZjK+1tF+5jImCxsqTIK6ff89JmH+bt98JYbX0CfphTdKCZS
	MHSI4pU/BMkN2M9XNcmRhCSaFJzFTEcHxHHkDES7UaCEDMH4nBIvSU7+rBniGFwyN7qf7hHQQ5tKd
	MCJN4ygVgWhGXrCkUUDYSP+Zz/IlCz5eaPgS4RR9u8drqwiifzi4ZhXgcNymUHhVzE46KlAr+Aivk
	S6RLVP9yv6i4Snu4TTzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0jG-00000006XEA-1n2p;
	Mon, 14 Dec 2026 07:44:14 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0jD-00000006XCp-2sq7
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 07:44:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797234250;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FwYPveZHaEeR4HHKL5/juNaPSRVtqSU/9HbZNmQMPMc=;
	b=XeK7fNe+TWe3HzcyaFtc+UCuCMkOK7h46flHu636PlUJfFE4Ld9d7gb9c7f4ygNszO3EVg
	3yqok13eI447DXL+CKklGJb3gy73OwvhT6pokAgH5oiRM0+4jyOvDFETvY8HnSw3NmHW8B
	BimZRFz6au/cCvuOs//yiJqLf+q/7ZU=
X-MC-Rep: binary re single
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-453-iQcBJHU1O1uJ4si3lAsy6Q-1; Mon, 14 Dec 2026 07:44:09 +0000
X-MC-Unique: iQcBJHU1O1uJ4si3lAsy6Q-1
X-Mimecast-MFC-AGG-ID: iQcBJHU1O1uJ4si3lAsy6Q_1797234248
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso2323412b3a.3
        for <kexec@lists.infradead.org>; Sun, 13 Dec 2026 23:44:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234248; x=1797839048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FwYPveZHaEeR4HHKL5/juNaPSRVtqSU/9HbZNmQMPMc=;
        b=RRDpOpfSqWNvk5sy6tmGGmVGWiRmmutBRY9bjf35aGVFVX4vlolt+0b+TWQW3P2CuI
         Jq+D28EcIPKcQICKR4Sj95JWeClSx5cDdQ+sINJGWOUBotKnnuFhqMbJFXgXekF+Hfpq
         h5HRMd5SoSEmVjFbovvbl5kuZM/fYLNmwdbG2ZFJMgvpUol3nxI0hBJOMp31yNp7zQjO
         1PQZFCH70swZmTsPJ5/2CisLGNRQ9CgagXAzXNpzcJpqGbo1MKksRhTD9Zd/0tt2x7xn
         7jhFI+ipQLafDSxJH2cjZ4SnCznAL/0wOMyzlP2kQHCxVByYf11AQAEyAtq9gqxUeIss
         CxqA==
X-Forwarded-Encrypted: i=1; AL+hErGSdvLpOzRMnUlqWzIRzboNiKe4hkDVb+7QQkyFrg9/CQ5sJmedeyknEbwa28tQNT2Fn7OFFw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEcz2V1JEcbWLp0Ceb9rWyym5vYPb9UWKx5/Za639mJW/1RyImd
	7guRbzQ6TWQ1GL7VFyAY+F1mY1d1NhsarVN9EH5Pjo8JzoDKcWkbhClTO869ptD+NnPxXpbtF3W
	7iUG5L43Fic4cYKe7Fuu9V6iVkjhPsPYRg6T7816r3BwSpnT14DwdclOQihRmDg==
X-Gm-Gg: AZFdTZd1i9vfQWrm+dkG1EtoR1KYpZCE2y6uWU4hWeVM6eoX3j6ff1U2VdUqqGio0Qf
	wY5wIjD7mZSFMX/zJOaku2PrmProzLh7nkl2bQkG4GihdZ2gtjTMnPkRyP0wLpsxmlDKasvJv9C
	evOpcZCeGMf7ZOp/jK1zRjGVgND0heROUy6RIwC0vLBfep/B7UuEapbQuZFfUQwhmuWnnnyniBs
	4HjIsot4VRE6gvSzUvASMv1OEl+I66c/FeIo5FzbNwqTUh7WGZ5kUsiVVKEAmyMcbxLPYHGRZ3B
	/GR2b9jfrl0iA9K0bg840YkCfxaz1btmLAoclPUf1EtkOHHoEyrvxWcxJBnxGePPZbkIxizOcY0
	1yIJvezbmPUq5V6ShnOMfgPoh8F53PDb9Olfw4V7BpBNMJzGBr3866ZGEwUeJu7xrtxJg
X-Received: by 2002:a05:6a00:92a6:b0:8e2:3cd6:4243 with SMTP id d2e1a72fcca58-8e9ea9c6c82mr4068606b3a.22.1797234247970;
        Sun, 13 Dec 2026 23:44:07 -0800 (PST)
X-Received: by 2002:a05:6a00:92a6:b0:8e2:3cd6:4243 with SMTP id d2e1a72fcca58-8e9ea9c6c82mr4068579b3a.22.1797234247527;
        Sun, 13 Dec 2026 23:44:07 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4574d37dsm2853189b3a.54.2026.12.13.23.44.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 23:44:07 -0800 (PST)
Message-ID: <9dd39e1a-e440-4846-9894-08dc56ad141b@redhat.com>
Date: Mon, 14 Dec 2026 13:13:59 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] arm64: kexec_file: load EFI zboot images directly
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Chris Down <chris@chrisdown.name>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org, linux-doc@vger.kernel.org
References: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: L_srB_V44x51Cq76lz9srQWGh74ulaHlCftCdN0v8C0_1797234248
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234412_019920_20C6E121 
X-CRM114-Status: GOOD (  24.46  )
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

Hi Chris,

On 10/12/26 6:29 pm, Mukesh Pilaniya wrote:
> On arm64 with CONFIG_EFI_ZBOOT, the kernel a distribution installs as
> /boot/vmlinuz is an EFI zboot image: a PE/COFF wrapper around a compressed
> bare Image, with only the outer PE signed for Secure Boot. kexec_file_load()
> has no loader for that format -- arm64 only understands the bare Image -- so a
> zboot kernel is rejected at probe with -ENOEXEC and cannot be loaded. Under
> Secure Boot, where kexec_file_load() is the only interface that verifies the
> signature, this leaves kdump with no crash kernel.
> 
> This series adds a kexec_file loader for zboot: verify the PE signature
> over the whole file, decompress the payload in the kernel, and load the
> resulting Image through the existing arm64 Image loader. Both formats
> Makefile.zboot can emit are supported: gzip (default) and zstd
> (CONFIG_KERNEL_ZSTD).
> 
>   Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
>   Patch 2 registers it in the arm64 kexec_file loader list.
>   Patch 3 adds zstd support.
> 
> Testing (QEMU, aarch64):
>   - gzip zboot with signature enforcement (lockdown on): the signed image
>     loads, unsigned and tampered images are rejected, and a crash kernel
>     stages (kexec_crash_loaded=1).
>   - zstd zboot: the image loads and a crash kernel stages; the signature
>     path is shared with gzip and unchanged
> 
> Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
> ---
> Changes in v2:
> - Patch 1: fix Kconfig placement; fix header (load_size/static_assert/MAGIC/PE checks); harden gzip; add memsz overflow guard
Thank you very much for your earlier review and testing, I really
appreciate it.

I haven't carried your Reviewed-by and Tested-by tags in this revision,
only because the code has changed significantly in v2 since your review,
and I did not want to assume your tags still apply without your
re-confirmation.

If you have a chance to take another look or test at your convenience, I
would be grateful to restore the tags with your ack.

> - Patch 3: fix zstd size discovery (FCS + legacy fallback) and help text ( Chris Down suggestion)
> - Link to v1: https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com
> 
> To: Catalin Marinas <catalin.marinas@arm.com>
> To: Will Deacon <will@kernel.org>
> To: Mark Rutland <mark.rutland@arm.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: Baoquan He <baoquan.he@linux.dev>
> To: Mike Rapoport <rppt@kernel.org>
> To: Pasha Tatashin <tatashin@kernel.org>
> To: Pratyush Yadav <pratyush@kernel.org>
> To: Nick Terrell <terrelln@fb.com>
> To: David Sterba <dsterba@suse.com>
> To: Jonathan Corbet <corbet@lwn.net>
> To: Shuah Khan <skhan@linuxfoundation.org>
> To: Randy Dunlap <rdunlap@infradead.org>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Cc: kexec@lists.infradead.org
> Cc: linux-doc@vger.kernel.org
> 
> ---
> Mukesh Pilaniya (3):
>       arm64: kexec_file: add EFI zboot image loader
>       arm64: kexec_file: register the EFI zboot loader
>       arm64: kexec_file: support zstd zboot images
> 
>  arch/arm64/Kconfig                     |   1 +
>  arch/arm64/include/asm/kexec.h         |   3 +
>  arch/arm64/kernel/Makefile             |   1 +
>  arch/arm64/kernel/kexec_zboot.c        | 351 +++++++++++++++++++++++++++++++++
>  arch/arm64/kernel/machine_kexec_file.c |   3 +
>  kernel/Kconfig.kexec                   |  20 ++
>  6 files changed, 379 insertions(+)
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261209-zboot-loader-e039e58b60c0
> 
> Best regards,
> --  
> Mukesh Pilaniya <mpilaniy@redhat.com>

-- 
Regards,
Mukesh Pilaniya


