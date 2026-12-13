Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABD1606A327
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c9PFPMAE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hfiuank3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IrctuER0vACJIU6YC6BXcBVSTp3xRq29VSK457A2PJY=; b=c9PFPMAEsa6pBp
	LHO0xsY4eE8SQ1hPBwBNUPoTapXcDjOm8dxPZsq8vhNtESYn2GOx3k/VDuo8kkLHGfkUTcXWC+lLC
	0tTHTk6OEc6SHWo8GHXdUewCycuESjm2OpWlrH0IqMUIlR2xZ/6snsOGazlcSEtv3fIiuWc2c7c37
	Qy4wUnWZTbD0oPiaq6DE3CVX8ESg+lMQOpbreG10EMJW/qistIl2dK0uRU5Du1BhfEL5ow243E4In
	DJHW3EPgRkDh9dEpk8UbZKwAP/kMS1xulpsPp1zqWwGqZhH/s3TbwEusVsoLmogpAD+RD82QpYGCe
	EWl00XfJnTkBi2DktMnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xco0X-00000005X5c-1yD7;
	Sun, 13 Dec 2026 18:09:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzw-00000005W61-36L6;
	Sun, 13 Dec 2026 18:08:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7A44444881;
	Sun, 13 Dec 2026 18:08:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3D661F01566;
	Sun, 13 Dec 2026 18:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185316;
	bh=IrctuER0vACJIU6YC6BXcBVSTp3xRq29VSK457A2PJY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Hfiuank3MkKmv68fHM7KPeWjAkRmXgeSK/2ERJTls4iprrWAagyRv9bNXoJUKpfNW
	 SI/wRcnbMqEm9hEB4aN63bHdzW57GH/LonK1hel9LLXBrRV6KdL8333fND5ICPqgx0
	 HIduCtTIOTt3gt4exCMsb9mJ5d4uZI/AJQIWNmo4Rt/VpLxpbXkusekptjPrYeAeW4
	 Z02SEDgK0Wgmv+C5qHtESrnUEyofB7GGC0CFTmrq4X217/wvfEYfrKrw+5zDLpNRt5
	 y86o6wLBkUok2r/guga0K9eiZLZffW8DHbrn4wDhVF29Ocy7Y+z8uRtOI2wYEQB7g9
	 31oto69neMJrQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 16/18] selftests/liveupdate: pci: Test bus numbers with
 pci=hpbussize
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-17-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-17-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527494.320979.17783362084712638829.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=659; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=lacmuV8RJT5Yitxy/eZpCViIW0ZXR2KYKAt7c7/nIhk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8EPGjyxjXnOC4Xl0makkm24Au00raMjgQKd
 Oas9w4U1U6JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fBAAKCRC7dyhM23N6
 3lDzD/9jUca18jsjFNtL72tRAg46mUhz9cx60HZQhKHzW2LUPFGGj84WBSZxcjZcUNqfrdXnX46
 89+ThEMbwsccptys4bf3NAaseuoVcu1p4kCZfLVzW3xaWuYYUDeQLOcZ9qtRazbdgpuc0ZVnuzf
 kgTgEd55S4G2stUdpch5Fkf8nCRc9vKh8VudDWEDu1T33qD4Fu40wKOfhk4W9toMrDThld05i2L
 S4m7lgDkWyXPyOTrcG6VFoxvD/2an8binTi3tAfby9GdCtO0ZsJhoyP2p0rzzo9rwOSrvveMZR8
 nQLsWLGIunltZe6diHeWe2qtyscE+paFp5Pa2J1AW9GIfLdJPEKZWjkPR+oTBRi4XAiY42BJYJp
 zPj3L+LMyiHNb6p6si+OVTGTKxfvt5NyWbUJd+d5a2m52h7hsQuoeFhE91FRbm9FheJQyn1NdYY
 2Jb/6bWDhw8FzwPPCOeOYBpLUPPbwhoawRkgyjP+f5NgusTH3+mIcQfg6XEgDowwqMjELs/UOA1
 CHDnjv14i+MYy0G+evM66WEv+UhN9JkAxLjAZsVn68d9PxI5a2EPXVkbF5W1Rhgga7iJ1sHFEQv
 EtMONbAd5Jr0Dgbe5HT7HnCfd6F1NXs4Er+4lD4C8ABiFb/YQcmbhXKF/HwmDTiyzOct+GTgg5m
 lei2N1g77oYmkDQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 00:39:53 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a PCI Live Update test that boots the next kernel with
> pci=hpbussize=16, which makes it reserve extra bus numbers below
> hotplug bridges, such as QEMU's PCIe ports.
> 
> Reassigning bus numbers with the same settings as the first kernel
> produces the same numbers again, so only the trace check would catch a
> next kernel that fails to keep them. With hpbussize=16 the reassigned
> numbers differ, so the checks in the next kernel catch it too. The test
> uses the switch topology.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


