Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39998606A327
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JaKHcDWc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7EjNWUd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wmZKTH/X5blpZfgTAIbNzzhtufPohb52Q+bG7r8TYyQ=; b=JaKHcDWcrRzZSx
	QPb0wQMJpXtH8B0yJJHSVUHXSbQZz5ig8eBqP+Dxe+x5XXzL5+KwSHzGeR5o1VRDL5yQFhJsoSLIb
	7r/YO/7QdfBG9+fQTspZoosvZR+nyF4sBlb4UHqEsCSTEV2Kyz9Jgo/Orr2y/rvIidx/BcyipbADl
	hfwunE8IVn8QkhpVgOPc43EVvJhR+A4JIsn5ImCpngl6tmhPzz3CCRUUSlvjIAZ70xV0tLvZIw/vj
	IGeB8qwMvoZYr7k5F7z8yVSLBJWshMjnrh6RtLGVdhN4II5MnGvD1Fh/vmh2tzSkeFwRihzrw0QwB
	rYbvy8dqhVykF7AuaDAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xco0a-00000005XD1-1MxM;
	Sun, 13 Dec 2026 18:09:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xco00-00000005WCD-3Kkn;
	Sun, 13 Dec 2026 18:08:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 391A461F2D;
	Sun, 13 Dec 2026 18:08:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649321F00936;
	Sun, 13 Dec 2026 18:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185320;
	bh=wmZKTH/X5blpZfgTAIbNzzhtufPohb52Q+bG7r8TYyQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=l7EjNWUdjqR66gG+hF0SAtXfpZOvKfEnxmNvTzt43pI2lx1dnzdqmc3rhMB86PgyV
	 nct/ITMlPAN0W9u6hQG77CdCO+E546qycPNrPBu7Y5EDGPKCewuoGLw+K4CVN4+CTY
	 WQQ1AGARNsaZawUrUjjWzyplZ9iycf9DVigwJyyYZI4G3FrRsXuuXRbuvYtoyywR9b
	 rPwOIrsYkIcj1zsgWT4bgcIfDgsMt/WBiZ+f/oGWOPCHG+qKL5LNh7+iVmuTdOeUyv
	 1JMeWPbwBi0prAt+SZDGHtVdH+bmoEQMCKPge2+obQuZnLmov/pOPC61CKZZNrxbI6
	 kEqzAovQLkxGw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 18/18] selftests/liveupdate: pci: Test ACS with
 pci=config_acs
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
In-Reply-To: <20261202003955.3607156-19-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-19-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527496.320979.4658498151151318243.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=467; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=EtACP10+EidpGjJfRo1brtZ90tmPw8mCZfLSAgpCtwY=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8EM3ps2GfSAUbw+t6UtzTZkka+Bt8Xmo6Zh
 W4+m5A1kW6JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fBAAKCRC7dyhM23N6
 3v57EADAyi73TI2jAvsBjcGkvbv/1zephn8W/6bUSWWL+xcTRw0fKtcO17XNmqCM7Y/fGEjNR4d
 mBIxR258SGD5xszufBDNjY6MlzVNmYR0cQe8nhNIXw3dOYyJyAoZGlMWD8ZALcABgXNgM6B0csC
 cboJrUzRLoUSLead5hwKp5plmyXSFKSAkI5yu5Zfor/9i2xWJyLfeLSHYt8+kbeOYbqcVpXJ3jh
 vETvXJZagXZh9LRcOJvAabGwUinDHPIde1jcf+kU89UeRGGcKJoxsyIxDnoMA1FcITemDYsFGXn
 Wux1SMm2IaRGCSOy2y7TxSFJ9yHJaECxYm0jLBBJYaGc6GUYKIzix3MuMrbcvvXvRBZTreLtb/E
 /6BrucE60RLEaHw48e7QXxemkvvueGv3GbAfG6RrVe2B54lFJam0Moa4Bp88mm+9e7CVlYNTgEa
 pQekYMYIClOAl6R4clBjUkk/w7ZxIdMnHwSl09BlGiLbBkUOehY4LviAXbS8SN+1ZZ4UBgEJb+t
 taITy4wnzptYlgJkVgNYrsB2OWDJtTwr4oGLbfFtlJk4JkY3PRkjmOmCcuBvTQx5NXFJJOTO2CT
 oLxfUxsPCR1D9+dumSs5nQreAym5W3lXxqLPv1qL9wmvt6kZBZsa/KQMb0SLxyusjMwm8snahKb
 4trX9xE++LAQ8ag==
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

On Wed, 02 Dec 2026 00:39:55 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a PCI Live Update test that configures different ACS controls in
> each kernel with pci=config_acs=. The next kernel must keep the ACS
> controls of the root port above the preserved endpoint, and apply its
> own to the root port above the control endpoint, which the test checks
> with -x acs.
> 
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


