Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A21606A31D
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 19:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ilFx58p;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bdERUo5V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UJ02ZNgxlRZ+p+gh+GUzAmregZVhN/MgVzi99pLOExI=; b=2ilFx58p3RRW0K3lPS4G6RjHmo
	AtWmvjP4kXmH0ofR1KqOIgxnPQFIkWn+21bCicQnyO3BYGGwRINo9HxdmM9bnQ+MsvLE3oG6GaB0/
	8sYVXmAZHvVpQOCgED80wcDrmU808bSNa1j/H6lVvU77APCp0N1K65d/DKCa8sOT3Api9UY/B9M2i
	ytP5dDdYRX9gbbx1/kuEInT7VDSxT0+XLd1FC201SvvJRui3qadAck5+AATV55qzelN1PzOuEOv8t
	RE+JdAL094QHLS4dv9kgikPDwlDKWDXFzJAVyuA8CM8pKA8icLNvG2dnLAynfflPL/1eMVsZZtFiS
	3r8RD9cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY2D-0000000BRPW-0UN9;
	Tue, 15 Dec 2026 19:18:01 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY27-0000000BROu-2JPH
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 19:17:59 +0000
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 17C1320B716D; Tue, 15 Dec 2026 11:17:48 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 17C1320B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797362268;
	bh=UJ02ZNgxlRZ+p+gh+GUzAmregZVhN/MgVzi99pLOExI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bdERUo5V+Iy0HgMP3D9lSc8gaTRS6m8OTR99tocnjfqKxVpRnzYZFGO2QvTERH0ig
	 f3wityReVLkWRYTxpWc/5bZMlB1eVBLd23MV6bspASTjSoDLeA30O3a+kvCRyE7TTw
	 ZZnlYrvKVP0cBWwA9cTQ0HhUoZs39jEW0/zy6yyk=
Date: Tue, 15 Dec 2026 11:17:48 -0800
From: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: kees@kernel.org, rppt@kernel.org, juri.lelli@redhat.com,
	nik.borisov@suse.com, tglx@kernel.org, vschneid@redhat.com,
	kprateek.nayak@amd.com, vincent.guittot@linaro.org, bp@alien8.de,
	jpoimboe@kernel.org, cgroups@vger.kernel.org, tony.luck@intel.com,
	david@kernel.org, mingo@redhat.com, akpm@linux-foundation.org,
	linux-mm@kvack.org, seanjc@google.com, ljs@kernel.org,
	zhangguopeng@kylinos.cn, dietmar.eggemann@arm.com, mhocko@suse.com,
	vinicius.gomes@intel.com, vbabka@kernel.org,
	linux-kernel@vger.kernel.org, peterz@infradead.org,
	surenb@google.com, hpa@zytor.com, x86@kernel.org,
	dmatlack@google.com, tim.c.chen@linux.intel.com,
	kexec@lists.infradead.org, pratyush@kernel.org,
	dave.hansen@linux.intel.com, rostedt@goodmis.org,
	gmonaco@redhat.com, jgross@suse.com, mgorman@suse.de,
	graf@amazon.com, linux-edac@vger.kernel.org, liam@infradead.org,
	ridong.chen@linux.dev, blum@kernel.org, longman@redhat.com,
	bsegall@google.com, srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com
Subject: Re: [PATCH v2 0/8] x86, sched, mm: Speed up CPU hotplug on large
 systems
Message-ID: <ayGSXCel82tmLhd0@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261019011446.834487-1-pasha.tatashin@soleen.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="XbXIUWgv9NCHF7v8"
Content-Disposition: inline
In-Reply-To: <20261019011446.834487-1-pasha.tatashin@soleen.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_111756_501681_A44E01DA 
X-CRM114-Status: UNSURE (   8.33  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--XbXIUWgv9NCHF7v8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Oct 18, 2026 at 09:14:38PM -0400, Pasha Tatashin wrote:
> For live update we require a fast CPU online and offline capability.
> However, sequentially offlining and onlining all application processors
> on modern high-core-count x86 servers exposes a series of hardware and
> algorithmic bottlenecks across arch/x86, the scheduler topology builder,
> deadline bandwidth accounting, and vmstat.

The scheduler patches also help at boot, when sched_init_smp() builds
the sched domains for all CPUs. On a Hyper-V guest with 640 vCPUs (AMD
EPYC 9965, 10 NUMA nodes), patches 5-7 on top of a v7.3 based tree
take sched_init_smp() from 85 ms to 35 ms (mean of 3 boots each). The
boot logs show no new warnings. I didn't test CPU hotplug with them.

Tested-by: Saurabh Sengar <ssengar@linux.microsoft.com> # 5/8-7/8, boot

- Saurabh

--XbXIUWgv9NCHF7v8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCayGSWwAKCRBbHLbp+maJ
pkFnAPoDjHS4vOxds3Jcf++GYkuMPqeFQENBowzSp8ugdAY76wD+P+vfI6uKphVg
A/KX+HtoMrQx1k7+6C5zpw4/YJ5jDwM=
=ZQTt
-----END PGP SIGNATURE-----

--XbXIUWgv9NCHF7v8--

