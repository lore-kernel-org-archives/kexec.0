Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDEE606A322
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 13:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JCkevPV+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+Zr1yqD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XWVF3Q1ZAnqHafphna0tWoBLMA6iCB6+w3smPh78tBE=; b=JCkevPV+eYVouQ
	iXSsyRnmXeKrxi18TsNLTuS7Q0Vz3MFkAyuiQ0+aO7XNv/krSHhTk7YLcJLtfycOV95kFXC/yb9yj
	Gz1FWsE+dKm4oOj4dggO5uwXf9C+XbX4dNfsngmajZms6DL5PnlY36IKVjlD+D0gwH62YWq+k/zbk
	8pVfEakMzV+yzT0zR6yTLDDkpwR0cDxt22EzUCIyMBbK53Q0w6bc0cSY8P0LhbNCAOnVI1ZFMN1Nr
	ouQ+MAjtSnkHPzHDomkgEOabFggqBJdOsLU4az4pXMvMUYRZo2iKLTq9uvSHR3yIOntiENQFS0adt
	2H0wLowYRQ29dYS/9ciA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYka-00000005o1P-0N6Z;
	Mon, 07 Dec 2026 13:27:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYkZ-00000005o1J-1rZd
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 13:27:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EF4D545179;
	Mon,  7 Dec 2026 13:27:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243F71F00A10;
	Mon,  7 Dec 2026 13:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650046;
	bh=XWVF3Q1ZAnqHafphna0tWoBLMA6iCB6+w3smPh78tBE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=c+Zr1yqDboGofnr7scldWc3zSUqGMLlrMgrzjCFT3MHlHGOdrrgVXHwEb21OAdNoL
	 oSWrqxL25jPGjkqTpZ8s8EPRtev5jBZaov65Dd/IcRiE87tYsGvxCRNX9Jfa9s0ZRA
	 I8aCjVU8O4CnfGkFanJpjleRFu9I68V8ITGcKe973UhMZPFk9CO9N1GgzcixeSyu/V
	 MyxT/m5zdKUxNBvdVGD8zNSj/nf2x/70p7BYyHoWE8z9hu1P/VmYS35SZ1CTfRvdLQ
	 8NxLDXLViI59eEe7AkTgFFtYnht4tO9nPtxzcMULra5b0WqLmyBDd3yrgc/ULtuMn1
	 zVjOWKweXIp8g==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 49D84198003A;
	Mon,  7 Dec 2026 08:27:23 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 08:27:23 -0500
X-ME-Sender: <xms:N7QWazIZHEARbJfoiXtsuKCxR3eCYj68QPN7llEDyWqVRxPHGdJmUQ>
    <xme:N7QWax96QPzek4q0ZeqlUzIK7feoVADJjwOqF3nEZE52H2vH0wjPazKmpKONrKaEt
    Rurw5xFLFSzwAeHK09U1AEXKGmMEzBZ1K2r_xRcQBcvoiL6IJitJmg5>
X-ME-Proxy-Cause: dmFkZTGIK8qIBLBrrqYkbOVMsR+D33EEhXH9xPbW+XsvbcyCnw2Hv1tcNz3G3h7qcjExsf
    j9Sv/lu70b1oYO4EgpVLY7lCjXVcPcLYR6qQ8uBKOMOf+1RFe2obcsjpxqu9qAyyf3mdFk
    JXiSR+M5r484wFCCUMpe0s8uYH/xH6lrZMHbSpcO2NJZd61IDIO2y99R2P3tJigulV85/Q
    LLrFbz5eGHSE0HeoteOQnH9IhvsECn5ZfI0qrn0AdFBeDNvmxLVaqyu1+DshsdTojHnSx7
    TX7QxbMhoEWolRbMX8lODybn7R4jSMuSUrlF2uSTcUkkxsP1HiLNkzIkHUunJZmRQTeyYY
    pu1GEddfi/AFIGg0hM9pxYV0if2JANmEIx6plPezgFGHXi4OzfOI/E4BUEmqOwUoKh5iGv
    zNbASB1bfq78sxf5plClWvhWlde8Fjvea1OguB/8l3rQ+78xlx55gRhISWmT8A49y0cgnP
    d4FG6BWH+wOAuGcDPL3XY6j+skL1dlX5xRWCKDFmOt8Vo3t3ylJw8M4N/WdDfyMCw7ox6l
    8a2ZNUz3W0U4lLQqrc3T/8+Vf266erD5MtlgLg9kLsOs5/ptYPomUDznyP9wCdZ1rndt2F
    uIxoOCTA1rt+qJ0i3GtXTJSXxG3gy1xtQrBSn2Tqpvdw6FuleTsYOTjsufgQ
X-ME-Proxy: <xmx:O7QWa-mUog32VwSWm-8vk6f1uOyyx2aZclyIr_JBmvhNiqSAReKeZQ>
    <xmx:O7QWa_DGf4TZ11Rgrlhqq-l2d4u4swI88dNWfuyePkq5nNF-_zOKbA>
    <xmx:O7QWa2w1EbovMGrY2dIjIpL2E--qp8jHIfJ3XWmY8Q3HubLVdGhIDA>
    <xmx:O7QWazcaBtT2xf8aAE9Qo5JzwR83v20kIroQXTQlu-KcAGwwwHQX6Q>
    <xmx:O7QWa4x9lYN3VmFJYG8l5jkZzrZ6QNvf8BnnSBH6xT53uBqGBgKKuwOk>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EAA84F80093; Mon,  7 Dec 2026 08:27:18 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 14:26:48 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>,
 "Jason Gunthorpe" <jgg@nvidia.com>
Cc: "Philipp Rudo" <prudo@redhat.com>, "Pingfan Liu" <atlarge80@qq.com>,
 "Mark Rutland" <mark.rutland@arm.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "John Fastabend" <john.fastabend@gmail.com>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>,
 "Jeremy Linton" <jeremy.linton@arm.com>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 "Simon Horman" <horms@kernel.org>, "Gerd Hoffmann" <kraxel@redhat.com>,
 "Vitaly Kuznetsov" <vkuznets@redhat.com>, "Viktor Malik" <vmalik@redhat.com>,
 "Jan Hendrik Farr" <kernel@jfarr.cc>, "Baoquan He" <baoquan.he@linux.dev>,
 "Andrew Morton" <akpm@linux-foundation.org>, kexec@lists.infradead.org,
 bpf@vger.kernel.org, systemd-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, "Dave Young" <ruirui.yang@linux.dev>
Message-Id: <2ff8cd2b-96a3-4dd9-97ac-ecfe958b6346@app.fastmail.com>
In-Reply-To: <f6b0a24c-d12b-4e3f-acf1-d49a6093cbeb@redhat.com>
References: <20260322014402.8815-1-piliu@redhat.com>
 <20261011201325.GA918242@nvidia.com>
 <722bd9d8-5620-498a-a6c2-d9a1f498e0b7@app.fastmail.com>
 <20261020194719.4fbd4e4a@rotkaeppchen> <20261020183609.GI3008132@nvidia.com>
 <C1A88CB3-C096-4E01-8EE4-1403C26EAC04@redhat.com>
 <f6b0a24c-d12b-4e3f-acf1-d49a6093cbeb@redhat.com>
Subject: Re: [PATCHv7 00/13] kexec: Use BPF lskel to enable kexec to load PE format
 boot image
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Fri, 4 Dec 2026, at 13:35, Mukesh Pilaniya wrote:
> On 04/12/26 4:27 pm, MUKESH KUMAR PILANIYA wrote:
>> Hi Ard,
>> Hi Jason,
>>=20
>> I've been testing and extending your efiloader-kexec branch
>> (https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/log/?=
h=3Defiloader-kexec)
>> and I'm preparing crash/kdump support on top of it. Here's where thin=
gs stand
>> in case it=E2=80=99s useful.
>>=20
>> Your branch's base had drifted behind mainline, so I rebased my local
>> copy of your commits onto current origin/master (3f963696da44). The t=
hree
>> efi:/efi-libstub prep commits that have since merged dropped out on t=
heir
>> own; the remaining six applied with zero conflicts.
>>=20
>> With that in place, I built the branch unmodified (rustc 1.99) and
>> confirmed all four PE formats load via kexec_file_load(): bare Image,
>> zboot, UKI, and UKI-with-zboot-inside. Each one ran its real EFI stub=
 and
>> suspended at ExitBootServices(), as expected.
>>=20

Thanks for testing! These are very useful data points, much appreciated.

My local branch has already progressed quite a bit: it removes the page =
size
restriction and some other limitations. It also permits the EFI loader t=
o be
built as a module, so that it can be removed after the kexec-load (the e=
xec
step does not rely on any of it). It also accepts CPIO archives serving =
as
the ESP (with the bootable image at EFI/BOOT/BOOTAA64.EFI as usual) so t=
hat
UKIs can find sidecars and other associated files

Another thing I intend to implement is kpkeys support, so that the memory
that the EFI runtime can write to is limited to the allocation set aside
for it. That should address some of the robustness/hardening concerns,
although the [signed] payload does still run at the kernel's privilege l=
evel.

In any case, this needs discussion with and buy-in from a wider audience:
distro folks, systemd folks, DRTM folks, etc etc. I personally think this
is the way to go for various reasons, but I don't know whether the arm64
maintainers share my enthousiasm.




