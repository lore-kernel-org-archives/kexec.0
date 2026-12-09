Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A80606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 07:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fPIKzqKo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMpYUDhU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kZEbd+I7hb3idR6iCgcx4b1NyDAB+RX04ypiXG66WoI=; b=fPIKzqKoa7KSHz
	EdX6zrClgEeiYkxZkj6iwvb1AEHkwkKspsGEzkBa6rQLXiO6qOzhwJNREYNEXmgZ+avKqqF5QO26d
	V0zv6ZbhbTI2jsxo41OZcfnylTnOBda+LL4Ri082TszxHQ2CuxML4KFbkxhAUlsF2NR8NRvtsLi7E
	0V3/HUnSrDaqmtOJROodHs/UneW6KJra2E8jpmuBFHmn0fPYvXN3tN/ZtLYHYcFbgzy16kEgNgJfb
	VPldWL007x4doEAHvtwAbUv1JrRsKCSjpxhuzEnue19CXYNFiDVvLC+YB4wnu1eyAiYvzgiBAsAjH
	ba3TupvWJMikqJs49MVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBnx-0000000B2E4-0hxc;
	Wed, 09 Dec 2026 07:09:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBns-0000000B2Df-3tVH
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 07:09:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 14E3F61E83;
	Wed,  9 Dec 2026 07:09:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E24561F00A07;
	Wed,  9 Dec 2026 07:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800167;
	bh=kZEbd+I7hb3idR6iCgcx4b1NyDAB+RX04ypiXG66WoI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=RMpYUDhU9PCse+/1jsenXRoFgDEByV1QwhgsZwqP4BWlRAc/1sd8s864mk6ZMDqRK
	 Z+HkWI43XJ/my3uAwsl6tRLccO6uzhdLThq1hMw7eNcbcJO06oaxYSJuunHwt2g8nY
	 MyL1xdtMaoPesVb/5luNlcX52GjG9MusrFHTsNXY/bOoNi+hzagO56CLwaFpJGYRwP
	 2nxeZ2FkWb8jddiVSmFTahD1KcdaitMQHUrEoBHiZiqfauqg7zYwCG+dtTaRB38Yhr
	 TdkzksHiFSXIidrximqMkXtEyfXz4VsXT0Kw+Pe8M/mdKzZMcXrJ+P9nhDVarW6GR2
	 r8KUR0eTG6S2g==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 3B96A198003A;
	Wed,  9 Dec 2026 02:09:24 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Wed, 09 Dec 2026 02:09:24 -0500
X-ME-Sender: <xms:n_4Ya-ZpvZ4dMpBhAGox3ABfJPTtLYyr-KuBNBLVr6ViKMgmGXaBjw>
    <xme:n_4Ya8OOYbOeNmrQUWtmfcHS1kTSwQit0BYigwIh15ntXnoPHy2u8BJ_xAUIHUJms
    oTF77kokrs5RFkmpNcHGZ_7r3Rb-oVGSH6J3hizuhXk59iWAamEa6wtFQ>
X-ME-Proxy-Cause: dmFkZTGewGSIjiq4moJ8uVi3szqniEjUDEEkVJdXKmgMWKO4MENhL/pu+ATEeWnUxw1fct
    xJIHhN0dOvXNx+V1pbIRhvCjywAwNefwVGOh/++7g6fvL8teyvlyKN0efERZU3nEeMmBTc
    t4wU6/9MHKtNonbnbIyBgJx4Uc2NafFmahuTyvxfbhaytOLvDSHbnxMboccNcaYMEYMKI7
    X5RHUXwcrfLRLmfzcXC7/vTMr4lziRfywzL5GzBWckxMMj3DOhX1M4VwbZrHYZmmLVqnqw
    F3IdxPe3l/eJNy150MAJONSusnOWvELmTUGsSSl3P0e3bK6gwzcEh8pBXts/rsrW0oByT1
    72j/aEGKsPa8XhyIKW/woPkzYXS8RYmqLhjyfiknrGXSnShNXbcup2F36WkJM5HfUrlmyQ
    JEE4j94IejuuFSft4U2PktkgKfDB3d/26k3Hvtt9r5fuFRNtgFDk+fht1uEsKUp+rsz3lq
    S3YFD+kahbK9mLZCJ21KttzzboJzTfJDntuIPK0eI/JjMgaaXpdHjoCC8MjVW1MJwclWf9
    AgMZquKMMHiTOTO/mulAdw8cixWsrbrE0cgOojCviOAuXlvQ2p1InEjCUcI6aMMZ9CN3dF
    Ry6o9zzi2BZRL1FkwNrvPOrE8oUsRdWXA49/+9HroexMafih0yNFxL9HcpQA
X-ME-Proxy: <xmx:pP4Ya721Pa79kUehYODODWmsy5y9yrWQSfRO-GNsK2C5-H1vMEhJnw>
    <xmx:pP4YazQ5e2G8N69Tgdp58v_YyBquyXq0nKEW4WlvXRFMJjBdszRpPg>
    <xmx:pP4Ya2D0eQiq2UysfjzwzZmZ2DWx8V5dTnc4WnocNga64s_dm9XM9Q>
    <xmx:pP4YaxugHvMm9QZ9bnWOTMRKDxPEjQpH6ob1WFuwU2Vetn9EI5Tthg>
    <xmx:pP4Ya6BXge-Hex3G8yYYgxUVrfXzNp84OnV4Y_OZbQWln_M5b0Wimcqd>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C4D2BF8009A; Wed,  9 Dec 2026 02:09:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 08:08:59 +0100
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
Message-Id: <9f76adf1-1454-4851-9f71-7477acdfa2e7@app.fastmail.com>
In-Reply-To: <f536ad39-74e3-4666-a3df-1c8d576e50be@redhat.com>
References: <20260322014402.8815-1-piliu@redhat.com>
 <20261011201325.GA918242@nvidia.com>
 <722bd9d8-5620-498a-a6c2-d9a1f498e0b7@app.fastmail.com>
 <20261020194719.4fbd4e4a@rotkaeppchen> <20261020183609.GI3008132@nvidia.com>
 <C1A88CB3-C096-4E01-8EE4-1403C26EAC04@redhat.com>
 <f6b0a24c-d12b-4e3f-acf1-d49a6093cbeb@redhat.com>
 <2ff8cd2b-96a3-4dd9-97ac-ecfe958b6346@app.fastmail.com>
 <f536ad39-74e3-4666-a3df-1c8d576e50be@redhat.com>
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



On Tue, 8 Dec 2026, at 08:18, Mukesh Pilaniya wrote:
> On 07/12/26 6:56 pm, Ard Biesheuvel wrote:
>>=20
>>=20
>> On Fri, 4 Dec 2026, at 13:35, Mukesh Pilaniya wrote:
>>> On 04/12/26 4:27 pm, MUKESH KUMAR PILANIYA wrote:
>>>> Hi Ard,
>>>> Hi Jason,
>>>>
>>>> I've been testing and extending your efiloader-kexec branch
>>>> (https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/log=
/?h=3Defiloader-kexec)
>>>> and I'm preparing crash/kdump support on top of it. Here's where th=
ings stand
>>>> in case it=E2=80=99s useful.
>>>>
>>>> Your branch's base had drifted behind mainline, so I rebased my loc=
al
>>>> copy of your commits onto current origin/master (3f963696da44). The=
 three
>>>> efi:/efi-libstub prep commits that have since merged dropped out on=
 their
>>>> own; the remaining six applied with zero conflicts.
>>>>
>>>> With that in place, I built the branch unmodified (rustc 1.99) and
>>>> confirmed all four PE formats load via kexec_file_load(): bare Imag=
e,
>>>> zboot, UKI, and UKI-with-zboot-inside. Each one ran its real EFI st=
ub and
>>>> suspended at ExitBootServices(), as expected.
>>>>
>>=20
>> Thanks for testing! These are very useful data points, much appreciat=
ed.
>>=20
>> My local branch has already progressed quite a bit: it removes the pa=
ge size
>> restriction and some other limitations. It also permits the EFI loade=
r to be
>> built as a module, so that it can be removed after the kexec-load (th=
e exec
>> step does not rely on any of it). It also accepts CPIO archives servi=
ng as
>> the ESP (with the bootable image at EFI/BOOT/BOOTAA64.EFI as usual) s=
o that
>> UKIs can find sidecars and other associated files
>>=20
>> Another thing I intend to implement is kpkeys support, so that the me=
mory
>> that the EFI runtime can write to is limited to the allocation set as=
ide
>> for it. That should address some of the robustness/hardening concerns,
>> although the [signed] payload does still run at the kernel's privileg=
e level.
>>=20
>> In any case, this needs discussion with and buy-in from a wider audie=
nce:
>> distro folks, systemd folks, DRTM folks, etc etc. I personally think =
this
>> is the way to go for various reasons, but I don't know whether the ar=
m64
>> maintainers share my enthousiasm.
>
> Thanks Ard, that's great to hear and good to know the local branch has
> moved on. I'd love to rebase the kdump work onto your latest rather th=
an
> let it drift; is it pushed anywhere I can pull, or should I wait until
> you're ready to publish it?
>

I've updated by git branch, so you can grab it from there.

> The module-as-removable-after-load design actually lines up nicely with
> kdump: the crash path doesn't need the loader at exec time either. The
> staged image, its page tables and the resume trampoline all live in
> crashk_res, and the jump at panic goes through the same cpu_soft_resta=
rt
> path as a normal kexec so the loader module can be unloaded after the
> crash kernel is staged and kdump still fires. I'll confirm that holds
> once I rebase onto your module-capable tree.
>

Excellent.

> The CPIO-as-ESP/sidecar support is interesting for the capture side too
> I'll re-run my kdump matrix (bare Image, zboot, UKI, UKI+zboot) on the
> new branch and report back, including a UKI-with-sidecar case.
>

OK. Note that the images in the cpio are called /kernel and /initrd.

> kpkeys sounds like the right direction for the hardening concerns; I'll
> keep the kdump path compatible with it as it lands.
>

Yes I need to prototype that next, but there is no support in QEMU yet so
I need to test it with FVP, which is a bit more involved.


