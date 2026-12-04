Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E37606A32F
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 10:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l+wy4rEi;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T5AwE3cY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P5nFwsEE0vw7w6q6OuJGYomH9l2beMNpee6LQKQCvD8=; b=l+wy4rEiesU/vF
	F8CxiJNY8FYVfPWc0GJwULFNSAp0Rp0Ib7PaNIEBCVz3FCR0QsCobaeYV5tfF80MBInELqJREWTTC
	Z4R9w9v1MTvi1DxfUaDQKD5QAEg+ObpiMnIYy+I1eHIjcFR8Ve5WGGqMF4JQOy9MB7gyOVPt6m0Fl
	MlKTqUPHyuQ3aGd0KiyFL5qyxSAwhKkF9ev+IUgMQzuOK/7IwW6nweGTnmyTSRswOfBF5KXMYejrE
	uQlBJrzlrmZF9UedT3T3StShzFzhXi9GYQ8Q03FcnfVAC0rXfkbPdp309yKYFfEJFrDO08qCID7zu
	dMPOjDSUgUumCp52JxVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQzC-000000003Wq-3PGK;
	Fri, 04 Dec 2026 10:57:54 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQz8-000000003VN-2ffd
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 10:57:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796381868;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P5nFwsEE0vw7w6q6OuJGYomH9l2beMNpee6LQKQCvD8=;
	b=T5AwE3cYwBo6zKDUOeaNAOau9fSEu/Ol3GDCXcKGByTrdHnG3fjzX6ch8J2ieMHRrR+eVK
	l5DdPDfmXVg9NH0nXFK2X/Q9ltoOXa6X49CvhPQjeUZTez7/Aohs1rJ/BD84P2WQHPvVw4
	XFAl2+O9HHXxViY39bcUWjQ58rWjnPE=
X-MC-Rep: binary re single
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com
 [74.125.82.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-588-TvefIglANySWtFW-1zuvuQ-1; Fri, 4 Dec 2026 10:57:46 +0000
X-MC-Unique: TvefIglANySWtFW-1zuvuQ-1
X-Mimecast-MFC-AGG-ID: TvefIglANySWtFW-1zuvuQ_1796381866
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5b37993ecso3700763c88.0
        for <kexec@lists.infradead.org>; Fri, 04 Dec 2026 02:57:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381866; x=1796986666;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LFCaUqRn+PZax7MsjN0m/hyWUoXwCycy7bIcmoxCkUI=;
        b=jV9RHowU69ZZzyY0M1GMGGG25WsCPuIZ8VdRrPsAjiyHnagKmA89UBq0tpoxzBnFSl
         v2QxQs5rX2u2YuqUFXyePdAjcCxtxzSwKiYDENxjD2u15aTV24kWjfVFN7sIij9s3Io0
         0+PV/q2qXRPiQroqO5iTi7P97GdB+s9zWmHDAsPTDlzXPqzTm1/eozsPZZKFqMf5LI3t
         zBaVOKbv8dmNZtAsqkyAaDMIG/L8ngDaceLDbsdQXWcSOVIvyTZnZRPXbzV7/OwOD4uz
         DE9qEekEm+jFZb2xhtONbYlGMes8BtLHvjOyGGx+Ox7bLHS7S12Y4E+47RXJm80N9s48
         8mLA==
X-Forwarded-Encrypted: i=1; AL+hErHkC7242hk8MfLZD2nuM0S0pW8lfCL25Gm2kEfuVJqUL9re7946xEv3VLjr5ZGJgyYpbmIyhQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+cLCtrWrQbOc+ekkPI3YjdlrR+wwLFY50v3GAmddgN4wGndV++
	ZokURrugj3agGhWkoZfmJthtfOnsNCh74FfmzmAIShmFMA7TpRoXTWgCd719p6fFMH2wbe7mTQq
	aEdQEIyE/X2PKfn1Gwt/KUQnvSQRFAT8eANzCF/mJD8CL/Qs7JIBuRyDlX8vmtw==
X-Gm-Gg: AZFdTZdsr3wpZO+Y3RIIFFh+sH+JBtrgQxjv9qnA4MOVAgdobnhN/hP6qKotwJvhDgY
	sOfY5NrVTmwRvs75KA6qBKBNIOe/4KT27gpfG5wic2bLyF5gmZ6Y1k5t5cM0I256GHNrTOCVlNV
	LqkQB4c5F00xAtuSVHQPLO3zJ2boWnfKQOaafasW/xiLqetLVon76gUoSht9HsVacHDEJL7l1ea
	/kUBbQeDJAHPO+iGDjlIlGg7rvGfDNuUfWbdqJ+pt4IAy5FN1QuxzU47P4svnfBAepcGjRePm0C
	889m0QWRIA3qXvhm2LP4Wwa+OOWkoIEyXVO8s1hqytPnHqYCMZia2v3/+AACQqVtR36Do7V2GfW
	NkuL/n0Uvza3fIr5JqJuKN6b9UpXl7Gx+CANpvHKy3JUhWBWc875VTRJabAY/2xOsyHGiSl+9rd
	U10W8=
X-Received: by 2002:a05:7022:b160:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b5d705507fmr1607447c88.1.1796381865540;
        Fri, 04 Dec 2026 02:57:45 -0800 (PST)
X-Received: by 2002:a05:7022:b160:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b5d705507fmr1607410c88.1.1796381865016;
        Fri, 04 Dec 2026 02:57:45 -0800 (PST)
Received: from smtpclient.apple ([2401:4900:1f29:b56e:4079:c15a:a28d:6bbe])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm7883578eec.0.2026.12.04.02.57.34
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:57:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCHv7 00/13] kexec: Use BPF lskel to enable kexec to load PE
 format boot image
From: MUKESH KUMAR PILANIYA <mpilaniy@redhat.com>
In-Reply-To: <20261020183609.GI3008132@nvidia.com>
Date: Fri, 4 Dec 2026 16:27:22 +0530
Cc: Philipp Rudo <prudo@redhat.com>,
 Ard Biesheuvel <ardb@kernel.org>,
 Pingfan Liu <atlarge80@qq.com>,
 Mark Rutland <mark.rutland@arm.com>,
 Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>,
 Jeremy Linton <jeremy.linton@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>,
 Simon Horman <horms@kernel.org>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Vitaly Kuznetsov <vkuznets@redhat.com>,
 Viktor Malik <vmalik@redhat.com>,
 Jan Hendrik Farr <kernel@jfarr.cc>,
 Baoquan He <baoquan.he@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 kexec@lists.infradead.org,
 bpf@vger.kernel.org,
 systemd-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Dave Young <ruirui.yang@linux.dev>
Message-Id: <C1A88CB3-C096-4E01-8EE4-1403C26EAC04@redhat.com>
References: <20260322014402.8815-1-piliu@redhat.com>
 <20261011201325.GA918242@nvidia.com>
 <722bd9d8-5620-498a-a6c2-d9a1f498e0b7@app.fastmail.com>
 <20261020194719.4fbd4e4a@rotkaeppchen> <20261020183609.GI3008132@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gAEA1dLQirlZkj-fNAfZo4Bf9rdN4bNjJdtrwvbEuYU_1796381866
X-Mimecast-Originator: redhat.com
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_025750_775799_FC14E106 
X-CRM114-Status: GOOD (  32.06  )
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ard,
Hi Jason,

I've been testing and extending your efiloader-kexec branch
(https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/log/?h=3Def=
iloader-kexec)
and I'm preparing crash/kdump support on top of it. Here's where things sta=
nd
in case it=E2=80=99s useful.

Your branch's base had drifted behind mainline, so I rebased my local
copy of your commits onto current origin/master (3f963696da44). The three
efi:/efi-libstub prep commits that have since merged dropped out on their
own; the remaining six applied with zero conflicts.

With that in place, I built the branch unmodified (rustc 1.99) and
confirmed all four PE formats load via kexec_file_load(): bare Image,
zboot, UKI, and UKI-with-zboot-inside. Each one ran its real EFI stub and
suspended at ExitBootServices(), as expected.

Along the way I hit a couple of build issues worth flagging. PTE_ADDR_HIGH
was undeclared on 4K + 48-bit PA in kexec_efi.c; I define it (and its
shift) as 0 for <=3D48-bit PA in pgtable-hwdef.h, and the branch now builds
under both PA_BITS_52 and 4K + PA_BITS_48. RESUME_SCTLR_EL2 also still
referenced ENDIAN_SET_EL2, which mainline removed in eab76a8e1880, so I
dropped it to get things compiling on current mainline.

The kdump work is five commits on top of your series:
https://github.com/mukeshpilaniya/linux/commits/kexec-efi-kdump/

  arm64: kexec_efi: Drop ENDIAN_SET_EL2 from RESUME_SCTLR_EL2
  arm64/mm: Define PTE_ADDR_HIGH for <=3D48-bit PA configurations
  arm64: kexec_efi: Implement crash (kdump) kernel loading
  arm64: kexec_efi: Support crashkernel=3D,high and CMA for crash kernels
  arm64: kexec: Enable the EFI loader for crash kernels

The idea is to carve the loader's working region out of crashk_res
instead of alloc_contig_pages, and let a crash-specific EFI memory map
confine the capture kernel to crashk_res =E2=80=94 the memmap is the confin=
ement.
elfcorehdr is placed in-region and handed over via the cmdline and DT, and
resume just reuses the existing cpu_soft_restart path at panic. On the
probe side, crash kernels keep preferring the raw Image loader (cheaper,
and it doesn't need EFI), and only fall back to the EFI loader for the
PE-only images (UKI, zboot) that the raw loader turns down.

I've taken this through a full kdump cycle end to end and get a valid
/proc/vmcore for both a bare Image crash kernel (via the raw loader) and a
zboot crash kernel (via the EFI loader).

A few things I haven't verified myself: the DRTM boot-CPU affinity (which
Abhishek has already covered on real hardware), deprivileged execution,
and the taint flag =E2=80=94 those are still on my list.

One limitation to note: dm-crypt keys aren't delivered to crash kernels
loaded through the EFI loader, so that path doesn't support encrypted
dumps yet.

Right now this discussion is still hanging off the old eBPF-approach thread=
;
I think it'd be cleaner to start a fresh thread for the efiloader work so
it's easier to follow. And I'd like to understand how you're planning to
get this series merged, so I can line up the kdump patches to fit in with t=
hat.

Thanks for the work on this =E2=80=94 it's solving a real gap for UKI/zboot=
 kexec.

Thanks
Mukesh Pilaniya

> On 21 Oct 2026, at 12:06=E2=80=AFAM, Jason Gunthorpe <jgg@nvidia.com> wro=
te:
>=20
> On Tue, Oct 20, 2026 at 07:47:19PM +0200, Philipp Rudo wrote:
>=20
>> The reason why I and Pingfan abandoned this approach and went for eBPF
>> instead was due to security concerns. Our premise is/was that the EFI
>> stub must not be able to harm the running kernel. Be it intentional or
>> not. That's a guarantee eBPF with its verifier can give but a simple
>> file signature can't.
>=20
> This seems too much to me, I think the approach of signature
> verification is sufficient. If you can load a module then you don't
> need to fiddle with some covoluted EFI attack. Distros should include
> their EFI signing key in the kernel keyring so a standard UKI passes
> the test.
>=20
> The eBPF approach fails from my perspective because it never actually
> runs the stub code or using the EFI entry point. My interest is to
> actually use the EFI entry point, not just treat it as some convoluted
> zip file.
>=20
>> But that still leaves the "unintentional malicious" case. Meaning,
>> that someone tries to be "smart" and does weird stuff in the EFI stub
>=20
> Buggy modules exist too, it is up the signer to take a position on
> that, IMHO. How can you have an "out of tree stub" if the only things
> loaded are signed by the kernel builder?
>=20
> Regardles, Ard's suggestion to move the execution from a kthread to a
> user thread could provide enough isolation to mititgate even this..
>=20
>> Two more comments with my distro head on.
>>=20
>> First, kdump is extremely important to us. So the final solution needs
>> to be able to load a crash kernel as well.
>=20
> And you want this to be a UKI too?
>=20
> I'm not sure it is so good for crash robustness to have so much more
> complexity in the boot path..
>=20
> Though I wonder if you can run the EFI flow when initially loading and
> staging the crash kernel? Then stop at the exit boot services and wait
> for a crash before jumping back into the flow.
>=20
> Jason
>=20


