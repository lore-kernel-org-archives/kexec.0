Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41913606A322
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 06:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OptFuTiW;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=au7MyHt5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=; b=OptFuTiW44Nqf3
	uWRUTNBlxMPzn5Lf8tbZ31eOCk8ezK+TrsL6LYutKTCXe5hGEFIp/UPRwoJgMuNfXtav+9Su0G4iD
	LvPD3T0e4oLJY6xOFKcUYquB7Fi/rWeaHoO82GrN8Rd3W1GTnb833HkSjkDWP1sysG80UfCQ4Drv9
	PRT0ViN8zu8DpdD7bNbuzuI76vQVJ3ZFeTLXxs+aWAagbVXa0x1tC06OH6pnPVl+iUKLbfBmMAkhu
	uYBP+0D5CS+dDa0z7b1hZztJf6QppcdjcOlfzSNA91xloMmmFqpVpSc0iYrkp8HXzBDLQftobBcON
	jBwKAQqH8zstWBIMJi7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLoF-00000009hlM-48YZ;
	Tue, 15 Dec 2026 06:14:47 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLoC-00000009hl1-2xDU
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 06:14:46 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so295739b3a.0
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 22:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1797315283; x=1797920083; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=;
        b=au7MyHt5pd/Grs0OWYHEm9kjvnAtlWxaLz+JAe8mCjg3tSkcQLzgw4pe2e1FBQTAk0
         8k4Gon4Rn3f/tW315LzyIMtaLBP+0hnpMQBTHJCmOoHmBilmGthDk4+8XKIfFxP71+NF
         IAHpyaaLTjmmicsdj6M8UcZJs8EI/EVy4JRSzOgM/cojIKhtI5V60eMoOleQGPRvjHT6
         Ut20VW6cls3xFlBUMYLWvZWwgovlrlsaDtYozAi2owZXv+vGKiytZGGcvwu5dYNUyfTg
         k6VkyBaspmBB2Kxo/0Qm7TPRW7iqp4khOmSKHY7clRpt8HQ+wtk7/aA5K0E1uAn0Gbul
         M/Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315283; x=1797920083;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=;
        b=D4SEfQNq0A+7xgLeXqPBaGcjU9pDoD35O8I9i+/V1+XrOBZqo87XuTZMIlx6TURdaL
         mL1cZ5kuiQa7fUxA/ngHu20kmL9edcHwqkDZ9ozqTASl/+j7XM92r0G+z4DHicuLbTMk
         K6AcaR7BoQHGamNkKwOBXnfbzERHuWC4F94ulKJsSCowav8HoEx00DAmQmpoF5+oqbaC
         g69nywY0elq5vXl0Ju5ic/kE7UDgDMdcwm7kJCEYLRnDJOqxG1XndReLhEUiuPnLl37y
         YIPr+Mj+uZbyqhgbeuUD1tjwXwCLw9GkPldquI2HkcLNjqXiOOk1LF8Z/GVfcZiqbILt
         cpsw==
X-Forwarded-Encrypted: i=1; AL+hErGkKKG4EMlEcJfL7D3GXzMIqrhk+jtibK5L0hbuzSWkrwqR/AxNcPJ6crnIuelWBeQJcAJhWw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFgVkwfuFlUrrmVc9KjcjzPKnvZ92vShfE9aZHpJf2X6mjOBdrf
	LQZUZkjTmb4oppJhJhYVcuR9JLw+AD5YgaHgJLZ97/941mCTwF63G9U8y13LjGMoefM=
X-Gm-Gg: AZFdTZfODO/9+FyYw697u3Yg1VVsMGlTp+t4e6m3ylyhjHF92R6NAfgdpBg41PlvK32
	td2Bbn8jfoVyCjVB/6pRWWdXsHSSMKuoviSWBOehuw4fiZMFM4lASxVGfbUxxvkuiBF7ZNrsxMH
	TWxwTsR3Mlm18nxwH0kouvQlTL6s9nhRoWaOqVYsLIdKQRUYcioSiugqk9VQEQaHZqbVsWoAeO2
	ErhWRJC2NPq85JCN5a5/GdYLoY7pfR1ziRpK1tPOvt2o6hfwT6eODnC7cdPRh9zcNkahdi/Z3U7
	Ao+X2CrrLFw8U8jw1lrMnyYI8vpLCHHo3EcFTi70Ig7bHKmASRjTfHXSXQKU2xiWBhLTr1JjuqT
	m9eSrWMvIkcmuBqHWXaiH/+M2V4ezyYHXcWWSwqVKyX0fzsxPp4fgD+TG8DcnjSA3x3crh7REFF
	X8Oich5SswAhxPcHtCxMSHWofW4phydtyjkGA4f31pj9qz7v+lnldKOYXhgyODLyQnlGpyD3W2F
	nvGqIGl/qsDJ7hTePZNQx2yZ4tFNHeyw4GNrURodh2cQKT9YvmQHcxvloS+xJ+G650/LW3iJ/El
	LZIIJRc0f7V4m0AzzTUgsbD8kSZ5v7bxB55hqigD5sEbJbGura9QxhjJfRpMOvGG4lMOSBKWK+4
	bheLywUZ60wHlDVSgH4F/0PhezGc=
X-Received: by 2002:a05:6a00:182a:b0:8e0:91dc:9944 with SMTP id d2e1a72fcca58-8e9ea5d81bcmr6524119b3a.25.1797315282996;
        Mon, 14 Dec 2026 22:14:42 -0800 (PST)
Received: from MBP-Saravanan-D.civet-hops.ts.net ([2405:201:e012:b159:a1:2265:a312:b8e3])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703a0esm827891b3a.17.2026.12.14.22.14.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 22:14:42 -0800 (PST)
From: Saravanan D <saravanand@crusoe.ai>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	liveupdate@lists.linux.dev,
	Ackerley Tng <ackerleytng@google.com>,
	Alexander Graf <graf@amazon.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>,
	Chris Down <chris@chrisdown.name>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>,
	David Woodhouse <dwmw2@infradead.org>,
	James Gowans <jgowans@amazon.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Maximillian Heyne <mheyne@amazon.de>,
	Mike Rapoport <rppt@kernel.org>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Pranjal Shrivastava <praan@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Praveen Kumar <kpraveen.lkml@gmail.com>,
	Sagi Shahar <sagis@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Tarun Sahu <tarunsahu@google.com>,
	Tycho Andersen <Tycho.Andersen@amd.com>,
	Vipin Sharma <vipinsh@google.com>,
	Vishal Annapurve <vannapurve@google.com>,
	Zhu Yanjun <yanjun.zhu@linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Rientjes <rientjes@google.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Ingo Molnar <mingo@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Kevin Tian <kevin.tian@intel.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Paul Turner <pjt@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Sean Christopherson <seanjc@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chao Gao <chao.gao@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	James Morse <james.morse@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Will Deacon <will@kernel.org>
Subject: Re: [RFC v2] OrphanVM: The Caretaker approach for Live Update
Date: Mon, 14 Dec 2026 22:14:11 -0800
Message-ID: <20261215061416.27322-1-saravanand@crusoe.ai>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207040844.3940737-1-tatashin@kernel.org>
References: <20261207040844.3940737-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_221444_769434_99A792AA 
X-CRM114-Status: GOOD (  35.21  )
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Thanks for writing this up. I raised this on Dec 14,2026 Hypervisor Live
Update call and I am following up here so the questions are on the list
with the relevant parts of the RFC next to it.

On Sun, Dec 06, 2026 at 11:08:43PM -0500, Pasha Tatashin wrote:
> Management Gap: the interval in which the host has no functioning
> control plane: from MO1 starting kexec until MO2 is ready to take the
> VMs back. With LC1..LCn, the VMs keep running through it.

[...]

> The invariant keeps the rest of the design simple. Device, IOMMU and
> interrupt-remapping state have exactly one owner chain, MO1 -> KHO ->
> MO2, and LC is not on it.

[...]

> LC services the data plane. It cannot perform control-plane hardware
> accesses: PCI config-space writes, FLR or reset, MSI-X vector
> reconfiguration, host-backed storage or network I/O, and host-managed
> guest memory allocation (page faults on unpopulated or overcommitted
> memory).

The three cases that follow this paragraph are all requests that the
guest or the VMM starts, and each one is either deferred, absorbed by a
guest retry or blocks a vCPU until MO2 is back.

I could not find the case where the device itself asks the host for
service while the guest runs. An SR-IOV virtual function is the example
I have in mind, and mlx5 is where we have seen it.

We pass ConnectX-7 InfiniBand VFs to guests with vfio-pci. The RDMA data
path of such a VF needs nothing from the host, which fits the LC model
well. The RDMA control path is different. When a guest creates a queue
pair or a completion queue, or registers a memory region, the guest's
mlx5 driver sends CREATE_QP, CREATE_CQ or CREATE_MKEY on the VF's own
command queue. The VMM does not trap any of this. Because the on-chip
SRAM is very small, the firmware then needs somewhere to store the new
context, and it stores it in host memory. When the pages it already
holds run low, it raises a PAGE_REQUEST event on the PF's event queue
that names the VF's function id and a page count. The PF driver in the
host answers by allocating those pages from host memory and giving them
to the firmware.

This is the steady path for a running guest and not something that only
happens when the VF is enabled. We have traced it from guest verbs down
to the host page allocations, and on our hosts the firmware pages held
for VFs grow with the RDMA objects the guests create. A large memory
registration alone can ask for many thousands of pages.

During the Management Gap the PF has no driver. MO1 has started kexec
and MO2 has not probed the PF yet, and the LC cannot stand in because
it has no PCI subsystem and is not on the owner chain. So a guest that
registers memory or opens a connection in that window causes a page
request that nobody answers. The mechanisms in Section 4.5 do not seem
to apply either, because the request never passes through the VMM. It
goes from the guest driver to the firmware and from the firmware to
the PF.

> MO1 keeps only its housekeeping CPU(s) and executes kexec into MO2 while
> LC1..LCn keep running their VMs. MO2 boots as it would boot normally
> during live update, skips preserved pCPUs in smp_init(), initializes
> host devices, and adopts the preserved PCI/VFIO/IOMMU/IRTE state without
> resetting active pass-through devices. The duration of this phase does
> not affect guest execution; it only bounds how long the control-plane
> limits of Section 4.5 apply.

For a VF this is where I am unsure. The guest's mlx5 driver is waiting
on a firmware command that cannot complete until the PF driver gives
pages, so the length of the gap does reach the guest, through the
command timeout in the guest driver. I do not know what the firmware
does with a page request that stays unanswered, and that may be a
question for the mlx5 maintainers.

1. Is a device initiated request to a host PF driver meant to be a
   fourth case in Section 4.5? If so, is the expectation that the
   device holds the request and MO2's PF driver picks it up after it
   adopts the PF ?

2. Does the design expect the PF driver to prepare before MO1 starts
   kexec, for example by giving the firmware enough pages for its VFs
   ahead of time, and would that be a new step for PF drivers in the
   freeze path ?

3. Is there a bound on the Management Gap that a PF driver or a guest
   VF driver can rely on?

4. Or is the expectation that an RDMA guest gets the PF itself, so the
   guest's own driver gives the firmware its pages and nothing is
   needed from a host driver during the gap ? That would take the PF
   away from the host, and we use the PF today to limit the firmware
   pages each VF can consume.

>  | T3.7 | VFIO live-device preservation and BAR dma-buf preservation     |
>  |      |   Keep bus mastering and DMA active without reset at freeze;   |
>  |      |   preserve PCI config state, resizable BARs, SR-IOV PF/VF and  |
>  |      |   iommufd domains (ATS, PASID); VFIO BAR dma-buf handler for   |
>  |      |   P2P and LC exposure                                          |

I read this, and item 5 of David's PCI roadmap [1], as preserving the
PF's SR-IOV configuration from MO1 to MO2 so the VFs are not torn down.
The November 30 notes [2] also mention NVIDIA looking at live update in
mlx5_core. All of that is about carrying state across the kexec. My
question is about the time in between, which a plain live update does
not have to think about because the guest is paused for it.

For us this decides whether the caretaker can run RDMA guests through
the gap or whether those VMs have to stay paused.

Thanks,
Saravanan D.

[1] https://lore.kernel.org/all/20261001232133.560284-1-dmatlack@google.com/
[2] https://lore.kernel.org/all/20261211040528.193294-1-tatashin@kernel.org/

